#!/usr/bin/env python3
import os, subprocess, hashlib, requests, json
OZ_VER="v5.5.0"
# map local lib path prefixes to GitHub repos
REPOS={
 "openzeppelin-contracts-upgradeable":("OpenZeppelin/openzeppelin-contracts-upgradeable", OZ_VER),
 "openzeppelin-contracts":("OpenZeppelin/openzeppelin-contracts", OZ_VER),
}
def norm(s): return "\n".join(l.rstrip() for l in s.replace("\r\n","\n").split("\n")).strip()
def fetch(repo,ver,path):
    url=f"https://raw.githubusercontent.com/{repo}/{ver}/{path}"
    r=requests.get(url,timeout=25)
    return r.text if r.status_code==200 else None
results=[]
seen=set()
for root,_,files in os.walk("contracts"):
    for f in files:
        if not f.endswith(".sol"): continue
        full=os.path.join(root,f)
        # only OZ lib files
        if "/lib/openzeppelin" not in full: continue
        # derive contracts-relative path
        idx=full.find("/lib/")
        rel=full[idx+5:]  # e.g. openzeppelin-contracts/contracts/token/ERC20/ERC20.sol
        parts=rel.split("/")
        pkg=parts[0]
        if pkg not in REPOS: continue
        repo,ver=REPOS[pkg]
        gh_path="/".join(parts[1:])  # contracts/...
        key=(pkg,gh_path)
        local=norm(open(full).read())
        localhash=hashlib.sha256(local.encode()).hexdigest()
        if key in seen: 
            # still record which contract dir it appeared in but skip refetch
            continue
        seen.add(key)
        up=fetch(repo,ver,gh_path)
        if up is None:
            results.append((pkg,gh_path,"UPSTREAM_NOT_FOUND",""))
            continue
        uphash=hashlib.sha256(norm(up).encode()).hexdigest()
        status="IDENTICAL" if localhash==uphash else "DIFFERS"
        results.append((pkg,gh_path,status,uphash[:12]))
print(f"OZ integrity vs {OZ_VER} (whitespace-normalized):")
diffs=0
for pkg,path,status,h in sorted(results):
    flag="" if status=="IDENTICAL" else "  <<<<< "
    if status!="IDENTICAL": diffs+=1
    print(f"  [{status}]{flag} {pkg}/{path}")
print(f"\nTotal files: {len(results)}, differing/missing: {diffs}")
json.dump([{"pkg":p,"path":pa,"status":s} for p,pa,s,h in results], open("integrity/oz_v5.5.0_check.json","w"), indent=2)
