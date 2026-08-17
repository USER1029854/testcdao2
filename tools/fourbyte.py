import sys, json, requests, time
def resolve(sel):
    sel = sel if sel.startswith("0x") else "0x"+sel
    try:
        r=requests.get(f"https://www.4byte.directory/api/v1/signatures/?hex_signature={sel}", timeout=20)
        res=r.json().get("results",[])
        # sort by id ascending (earliest submissions, usually canonical)
        res=sorted(res, key=lambda x:x["id"])
        return [x["text_signature"] for x in res]
    except Exception as e:
        return [f"ERR:{e}"]
if __name__=="__main__":
    sels=sys.argv[1:]
    for s in sels:
        cands=resolve(s)
        print(f"{s}: {cands}")
        time.sleep(0.2)
