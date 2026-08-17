#!/usr/bin/env python3
import sys, json, requests, re; sys.path.insert(0,'tools')
from web3 import Web3
from eth_abi import encode as abi_encode, decode as abi_decode
EP="https://bsc-dataseed.binance.org"
UNPRIV="0x00000000000000000000000000000000DeaDBeef"
KNOWN_ERR={"0x08c379a0":"Error(string)","0x4e487b71":"Panic","0x118cdaa7":"OwnableUnauthorizedAccount",
 "0x1e4fbdf7":"OwnableInvalidOwner","0xe2517d3f":"AccessControlUnauthorizedAccount","0xf92ee8a9":"InvalidInitialization",
 "0x094c1ba4":"CustomAuth_094c1ba4(operator-gate)","0xa832781a":"Err_a832781a","0xd92e233d":"ZeroAddress",
 "0x82b42900":"Unauthorized","0x2f7a8ee1":"NotStarted?"}
def selh(sig): return Web3.keccak(text=sig).hex()[:8]
def ecall(to,data,frm):
    p={"jsonrpc":"2.0","method":"eth_call","params":[{"to":to,"from":frm,"data":data},"latest"],"id":1}
    r=requests.post(EP,json=p,timeout=12).json()
    return r
def enc(argstr):
    ts=[t.strip() for t in argstr.split(",") if t.strip()]
    vs=[]
    for t in ts:
        if t.endswith("[]"): vs.append([])
        elif t=="address": vs.append("0x0000000000000000000000000000000000000000")
        elif t.startswith(("uint","int")): vs.append(0)
        elif t=="bool": vs.append(False)
        elif t=="string": vs.append("")
        elif t=="bytes": vs.append(b"")
        elif t.startswith("bytes"): vs.append(b"\x00"*int(t[5:]))
        else: vs.append(0)
    return abi_encode(ts,vs).hex() if ts else "", ts
def dec_rev(h):
    if not h or h=="0x": return "REVERT(empty)"
    b=bytes.fromhex(h[2:]); s="0x"+b[:4].hex()
    if s=="0x08c379a0":
        try: return f'REVERT Error("{abi_decode(["string"],b[4:])[0]}")'
        except: return "REVERT Error(?)"
    return f"REVERT {KNOWN_ERR.get(s,s)}"
def run(label, addr, evj, sel_names):
    funcs=json.load(open(evj))["functions"]
    out=[]
    for f in funcs:
        if f["mut"] in ("view","pure"): continue
        try:
            data,ts=enc(f["args"])
        except Exception as e:
            out.append({"selector":f["selector"],"name":(sel_names.get(f['selector']) or ['?'])[0],"outcome":f"skip-encode"}); continue
        cd="0x"+f["selector"]+data
        try:
            r=ecall(addr,cd,UNPRIV)
            if "result" in r:
                oc=f"SUCCESS ret={r['result'][:20]}"
            else:
                err=r.get("error",{})
                d=err.get("data","") if isinstance(err,dict) else ""
                if isinstance(d,str) and d.startswith("0x"): oc=dec_rev(d)
                else:
                    m=err.get("message","") if isinstance(err,dict) else str(err)
                    mm=re.search(r"reverted:?\s*(.*)",m)
                    oc="REVERT "+(mm.group(1)[:70] if mm and mm.group(1) else "(no-data) "+m[:50])
        except Exception as e:
            oc=f"timeout/err {str(e)[:40]}"
        nm=(sel_names.get(f['selector']) or ['?'])[0]
        out.append({"selector":f["selector"],"name":nm,"outcome":oc})
    print(f"\n=== {label} ({addr}) unpriv={UNPRIV} ===")
    for r in out: print(f"  {r['selector']} {r['name']:38s} -> {r['outcome']}")
    return out
if __name__=="__main__":
    sn=json.load(open("recovered/_selector_names.json"))
    tgts=json.loads(sys.argv[1])
    allres={}
    try: allres=json.load(open("recovered/_simulation_results.json"))
    except: pass
    for label,addr,ev in tgts:
        allres[label]=run(label,addr,ev,sn)
        json.dump(allres,open("recovered/_simulation_results.json","w"),indent=2)
