#!/usr/bin/env python3
"""Raw JSON-RPC helper for BSC via requests (respects agent proxy + CA)."""
import json, time, requests
from web3 import Web3
from eth_abi import encode as abi_encode, decode as abi_decode

ENDPOINTS = [
    "https://bsc-dataseed.binance.org",
    "https://bsc.publicnode.com",
    "https://bsc-dataseed1.defibit.io",
    "https://bsc-dataseed1.ninicoin.io",
]

def rpc(method, params):
    payload = {"jsonrpc":"2.0","method":method,"params":params,"id":1}
    last = None
    for ep in ENDPOINTS:
        for attempt in range(2):
            try:
                r = requests.post(ep, json=payload, timeout=30)
                d = r.json()
                if "result" in d:
                    return d["result"]
                last = d.get("error")
            except Exception as e:
                last = str(e); time.sleep(1)
    raise RuntimeError(f"RPC failed {method}: {last}")

def get_code(addr):          return rpc("eth_getCode", [addr, "latest"])
def get_storage(addr, slot): return rpc("eth_getStorageAt", [addr, slot, "latest"])
def get_balance(addr):       return rpc("eth_getBalance", [addr, "latest"])
def get_tx(h):               return rpc("eth_getTransactionByHash", [h])
def get_receipt(h):          return rpc("eth_getTransactionReceipt", [h])
def block_number():          return int(rpc("eth_blockNumber", []), 16)

def sel(sig):
    return "0x" + Web3.keccak(text=sig).hex()[:8]

def eth_call(to, data, frm=None):
    tx = {"to": to, "data": data}
    if frm: tx["from"] = frm
    return rpc("eth_call", [tx, "latest"])

def call_fn(to, sig, argtypes=None, args=None, frm=None):
    data = sel(sig)
    if argtypes:
        data += abi_encode(argtypes, args).hex()
    return eth_call(to, data, frm)

def call_dec(to, sig, out_types, argtypes=None, args=None, frm=None):
    r = call_fn(to, sig, argtypes, args, frm)
    return abi_decode(out_types, bytes.fromhex(r[2:]))

def addr(h):  return Web3.to_checksum_address("0x"+h[-40:])

if __name__ == "__main__":
    import sys
    print(rpc(sys.argv[1], json.loads(sys.argv[2]) if len(sys.argv)>2 else []))
