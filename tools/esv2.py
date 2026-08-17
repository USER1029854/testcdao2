#!/usr/bin/env python3
"""Etherscan V2 API helper for BSC contract audit."""
import os, sys, json, time, urllib.parse, urllib.request

KEY = os.environ.get("ES_KEY", "R6PYYNEX4CNFAXX4YX3K8W4NXSBGGG4QGJ")
BASE = "https://api.etherscan.io/v2/api"

def call(chainid, module, action, **params):
    q = {"chainid": chainid, "module": module, "action": action, "apikey": KEY}
    q.update(params)
    url = BASE + "?" + urllib.parse.urlencode(q)
    for attempt in range(5):
        try:
            with urllib.request.urlopen(url, timeout=40) as r:
                data = json.loads(r.read().decode())
            return data
        except Exception as e:
            if attempt == 4:
                return {"status":"0","message":"EXC","result":str(e)}
            time.sleep(1.5*(attempt+1))

if __name__ == "__main__":
    chainid = sys.argv[1]; module = sys.argv[2]; action = sys.argv[3]
    kw = dict(a.split("=",1) for a in sys.argv[4:])
    print(json.dumps(call(chainid, module, action, **kw), indent=2))
