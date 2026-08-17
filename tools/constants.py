#!/usr/bin/env python3
"""Extract embedded constants (addresses, 32-byte words, selectors) from EVM runtime bytecode."""
import sys, re, json
from web3 import Web3

# Known/uninteresting addresses to still report but tag
KNOWN = {
 "0x55d398326f99059ff775485246999027b3197955":"USDT(BSC)",
 "0x10ed43c718714eb63d5aa57b78b54704e256024e":"PancakeRouterV2",
 "0xca143ce32fe78f1f7019d7d551a6402fc5350c73":"PancakeFactoryV2",
 "0x8d65744527f55d0b2338350912d5c99a81ddf0e2":"ProToken",
 "0xa9d33e9203e7d4b9ea8f37eca73cfe810c5d7cd0":"CDaoToken",
 "0x000000000000000000000000000000000000dead":"dead",
 "0x86ac451a0c0bcac5b74116ae90832e89e9c630df":"pair1_CDAO_Pro",
 "0x63844bd4bfad910b1643713302a1cc1ed20d50c3":"pair2_USDT_Pro",
 "0xf9074b5c035c961443373f78a6344e5adc61d314":"treasury_proxy",
 "0xc2d8595fe8d904a8665059d68a6fa2467df09a13":"gov/rbs_proxy",
}
def extract(code_hex):
    code = bytes.fromhex(code_hex[2:] if code_hex.startswith("0x") else code_hex)
    i=0; n=len(code)
    push20=[]; push32=[]; other_push={}
    # split off trailing CBOR metadata (ipfs) if present
    while i < n:
        op = code[i]
        if 0x60 <= op <= 0x7f:  # PUSH1..PUSH32
            sz = op - 0x5f
            val = code[i+1:i+1+sz]
            if sz==20:
                a=Web3.to_checksum_address(val)
                push20.append(a)
            elif sz==32:
                push32.append("0x"+val.hex())
            i += 1+sz
        else:
            i += 1
    # dedup preserving order
    def ddp(x):
        seen=set(); out=[]
        for v in x:
            if v not in seen: seen.add(v); out.append(v)
        return out
    push20=ddp(push20); push32=ddp(push32)
    # classify push32: zero, small ints, function-selector-in-word, keccak-like, ascii
    words=[]
    for w in push32:
        b=bytes.fromhex(w[2:])
        iv=int(w,16)
        tag=[]
        if iv==0: tag.append("zero")
        if iv < (1<<32) and iv>0: tag.append(f"uint={iv}")
        # ERC1967 / EIP slots
        eip={
          "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc":"ERC1967.impl",
          "0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103":"ERC1967.admin",
          "0xa3f0ad74e5423aebfd80d3ef4346578335a9a72aeaee59ff6cb3582b35133d50":"ERC1967.beacon",
          "0x9016d09d72d40fdae2fd8ceac6b6234c7706214fd39c1cd1e609a0528c199300":"OZ.Ownable.storage",
          "0xf0c57e16840df040f15088dc2f81fe391c3923bec73e23a9662efc9c229c6a00":"OZ.Initializable.storage",
        }
        if w in eip: tag.append(eip[w])
        # ascii printable?
        try:
            s=b.rstrip(b"\x00").decode("ascii")
            if s.isprintable() and len(s)>=3: tag.append(f"ascii={s!r}")
        except: pass
        words.append({"word":w,"tags":tag})
    addrs=[]
    for a in push20:
        addrs.append({"addr":a,"known":KNOWN.get(a.lower(),"")})
    return {"addresses":addrs,"words32":words}

if __name__=="__main__":
    code=open(sys.argv[1]).read().strip()
    print(json.dumps(extract(code), indent=2))
