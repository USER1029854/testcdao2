#!/usr/bin/env python3
"""Fetch verified source for a BSC contract and write real files under contracts/<label>/."""
import sys, os, json
sys.path.insert(0,'tools')
from esv2 import call as es

def write_sources(label, address, outbase="contracts"):
    d = es(56,"contract","getsourcecode",address=address)
    if d.get("status")!="1":
        print(f"[{label}] getsourcecode FAILED: {d.get('result')}"); return None
    r=d["result"][0]
    cn=r.get("ContractName","")
    if not cn:
        print(f"[{label}] NOT VERIFIED"); return None
    sc=r["SourceCode"]
    outdir=os.path.join(outbase,label)
    os.makedirs(outdir, exist_ok=True)
    # metadata
    meta={k:r.get(k) for k in ["ContractName","CompilerVersion","OptimizationUsed","Runs","EVMVersion","LicenseType","Proxy","Implementation","ConstructorArguments","SwarmSource"]}
    meta["address"]=address
    json.dump(meta, open(os.path.join(outdir,"_metadata.json"),"w"), indent=2)
    files={}
    if sc.startswith("{{"):
        obj=json.loads(sc[1:-1]); srcs=obj.get("sources",obj)
        for path,v in srcs.items():
            files[path]= v["content"] if isinstance(v,dict) else v
    elif sc.startswith("{"):
        try:
            obj=json.loads(sc); srcs=obj.get("sources",obj)
            for path,v in srcs.items():
                files[path]= v["content"] if isinstance(v,dict) else v
        except Exception:
            files[f"{cn}.sol"]=sc
    else:
        files[f"{cn}.sol"]=sc
    for path,content in files.items():
        full=os.path.join(outdir,path)
        os.makedirs(os.path.dirname(full) or outdir, exist_ok=True)
        open(full,"w").write(content)
    print(f"[{label}] {cn} @ {address}: wrote {len(files)} file(s), proxy={r.get('Proxy')} impl={r.get('Implementation')}")
    return {"name":cn,"files":list(files.keys()),"meta":meta}

if __name__=="__main__":
    targets = [
        ("pro-token_0x8d6574",           "0x8d65744527f55d0b2338350912d5c99a81ddf0e2"),
        ("pancake-pair_targetPool_0x86ac45","0x86ac451a0c0bcac5b74116ae90832e89e9c630df"),
        ("pancake-factory_0xca143c",     "0xca143ce32fe78f1f7019d7d551a6402fc5350c73"),
        ("governance-proxy_0xc2d859",    "0xc2d8595fe8d904a8665059d68a6fa2467df09a13"),
        ("governance-impl-RBSControl_0xd50eda","0xD50Eda29d59B207d6FbA31b4CFC1eFC76276e888"),
        ("safe-proxy_0x912008",          "0x912008f7f56650bfcba8102cdcd8abd889769997"),
        ("safe-singleton_0x29fcb4",      "0x29fcB43b46531BcA003ddC8FCB67FFE91900C762"),
    ]
    for label,addr in targets:
        write_sources(label,addr)
