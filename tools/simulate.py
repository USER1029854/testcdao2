#!/usr/bin/env python3
"""Simulate calling state-changing fns from an unprivileged EOA against live state; record guards."""
import sys, json; sys.path.insert(0,'tools')
from rpc import rpc, sel
from web3 import Web3
from eth_abi import encode as abi_encode

UNPRIV = "0x00000000000000000000000000000000DeaDBeef"  # arbitrary unprivileged caller

KNOWN_ERR = {
 "0x08c379a0":"Error(string)",
 "0x4e487b71":"Panic(uint256)",
 "0x118cdaa7":"OwnableUnauthorizedAccount(address)",
 "0x1e4fbdf7":"OwnableInvalidOwner(address)",
 "0xe2517d3f":"AccessControlUnauthorizedAccount(address,bytes32)",
 "0x094c1ba4":"CustomAuth_094c1ba4 (progov operator gate)",
 "0xa832781a":"CustomError_a832781a (zero-addr?)",
 "0xd92e233d":"ZeroAddress()",
 "0x82b42900":"Unauthorized()",
 "0x2f7a8ee1":"?",
}

def encode_zero_args(argstr):
    if not argstr.strip(): return b"", []
    types=[t.strip() for t in argstr.split(",") if t.strip()]
    vals=[]
    for t in types:
        if t.endswith("[]"): vals.append([])
        elif t=="address": vals.append("0x0000000000000000000000000000000000000000")
        elif t.startswith("uint") or t.startswith("int"): vals.append(0)
        elif t=="bool": vals.append(False)
        elif t.startswith("bytes") and t!="bytes": vals.append(b"\x00"*int(t[5:]) if t[5:] else b"")
        elif t=="bytes": vals.append(b"")
        elif t=="string": vals.append("")
        else: vals.append(0)
    try:
        return abi_encode(types, vals), types
    except Exception as e:
        return None, types

def decode_revert(hexret):
    if not hexret or hexret=="0x": return ("revert", "empty/no-reason")
    b=bytes.fromhex(hexret[2:])
    sel4="0x"+b[:4].hex()
    name=KNOWN_ERR.get(sel4, sel4)
    if sel4=="0x08c379a0":
        try:
            from eth_abi import decode as d
            msg=d(["string"], b[4:])[0]; return ("revert", f'Error("{msg}")')
        except: return ("revert","Error(?)")
    if sel4=="0x4e487b71":
        try:
            from eth_abi import decode as d
            code=d(["uint256"], b[4:])[0]; return ("revert", f"Panic({hex(code)})")
        except: return ("revert","Panic(?)")
    return ("revert", name)

def simulate(addr, funcs, frm=UNPRIV):
    results=[]
    for fn in funcs:
        if fn["mut"] in ("view","pure"): continue
        data, types = encode_zero_args(fn["args"])
        if data is None:
            results.append({"selector":fn["selector"],"args":fn["args"],"outcome":"skip(encode)"}); continue
        calldata = sel_from(fn["selector"]) + data.hex()
        try:
            r = rpc("eth_call", [{"to":addr,"from":frm,"data":"0x"+calldata},"latest"])
            results.append({"selector":fn["selector"],"args":fn["args"],"outcome":"SUCCESS(no-revert)","ret":r[:40]})
        except Exception as e:
            msg=str(e)
            # extract revert data if present
            import re
            m=re.search(r"(0x[0-9a-fA-F]{8,})", msg)
            if m:
                kind,reason=decode_revert(m.group(1))
                results.append({"selector":fn["selector"],"args":fn["args"],"outcome":f"REVERT: {reason}"})
            elif "execution reverted" in msg:
                # reason string maybe in message
                mm=re.search(r"execution reverted:?\s*(.*)", msg)
                results.append({"selector":fn["selector"],"args":fn["args"],"outcome":f"REVERT: {mm.group(1)[:80] if mm else 'no-data'}"})
            else:
                results.append({"selector":fn["selector"],"args":fn["args"],"outcome":f"ERR: {msg[:80]}"})
    return results

def sel_from(s):
    return s if s.startswith("0x")==False and len(s)==8 else s.replace("0x","")

if __name__=="__main__":
    # map: label -> (live_address, evmole_json)
    TARGETS = {
     "progov_impl@0x96079ef9(proxy)": ("0x96079ef9b7630a55608a3d4b90733ac56434a5ff","recovered/progov_impl/progov_impl.evmole.json"),
     "proxyadmin@0xd290bd": ("0xd290bd0810f075e0b6128e9d3a08948dfc985b66","recovered/proxyadmin/proxyadmin.evmole.json"),
     "bondCalculator@0xeeb3cab4": ("0xeeb3cab4496deea75dbc005b9eb675e03cda5584","recovered/bondCalculator/bondCalculator.evmole.json"),
     "manager@0x7b09e3(proxy)": ("0x7b09e3740b36ac42ddcdb0b174c657760d7087d5","recovered/manager_impl/manager_impl.evmole.json"),
     "feeReceiver@0x543302(proxy)": ("0x543302e9d9411e563ad8266ceef2a85b66050832","recovered/feeReceiver_impl/feeReceiver_impl.evmole.json"),
     "reserveDepositor@0xd337641(proxy)": ("0xd337641111ddeb1d1f15b55c5931ecf34a7865ba","recovered/reserveDepositor_impl/reserveDepositor_impl.evmole.json"),
     "liquidityDepositor@0x941d4d(proxy)": ("0x941d4dcf45b7dd8d2c635c78fb21e03d55510298","recovered/liquidityDepositor_impl/liquidityDepositor_impl.evmole.json"),
    }
    names=json.load(open("recovered/_selector_names.json"))
    allout={}
    for label,(addr,ev) in TARGETS.items():
        funcs=json.load(open(ev))["functions"]
        res=simulate(addr, funcs)
        for r in res:
            cands=names.get(r["selector"],[])
            r["name"]=cands[0] if cands else "?"
        allout[label]=res
        print(f"\n=== {label}  ({addr}) — unprivileged caller {UNPRIV} ===")
        for r in res:
            print(f"  {r['selector']} {r['name']:34s} -> {r['outcome']}")
    json.dump(allout, open("recovered/_simulation_results.json","w"), indent=2)
