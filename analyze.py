import json, statistics as S, sys
EXCLUDE = {"11ce0407b6":"tool compat","0945aa84c6":"revert","d477fbc46b":"rename","2a947c5e7f":"timing refactor",
  "86c1775a64":"timing refactor","16177fe8db":"timing refactor","2a90ef94ed":"timing refactor","b897300cbd":"timing refactor",
  "24cbc32249":"assertion","35bbdb7be3":"FI hardening","d059979af6":"RVFI refactor"}
if __name__=="__main__":
  R=[json.loads(l) for l in open(sys.argv[1] if len(sys.argv)>1 else "results/ibex_fixes.jsonl")]
  ok=[r for r in R if r["status"]=="ok" and r["commit"] not in EXCLUDE]
  def med(x): return S.median(x) if x else float('nan')
  def q(x,p): x=sorted(x); return x[min(len(x)-1,int(p*len(x)))]
  rows=[]
  for r in ok:
      po=[p for p in r["per_output"] if p["sound"]]
      best=min(po,key=lambda p:p["ordered_tokens"])
      medo=sorted(po,key=lambda p:p["ordered_tokens"])[len(po)//2]
      rows.append(dict(c=r["commit"],d=r["design_tokens"],kmin=min(p["k"] for p in po),
          cone_best=best["cone_tokens"],ord_best=best["ordered_tokens"],ord_med=medo["ordered_tokens"],cone_med=medo["cone_tokens"],
          pathf_best=best["path_file_tokens"],pathf_med=medo["path_file_tokens"],rcfile=r["rc_file_tokens"],nout=len(po),
          kmed=medo["k"]))
  print(f"functional bug fixes analysed: {len(rows)}  (excluded {len([r for r in R if r['commit'] in EXCLUDE])})")
  for key,lab in [("d","full design (all RTL files)"),("rcfile","oracle: just the file(s) containing the fix"),
                  ("pathf_med","files on causal path symptom->fix (median symptom)"),
                  ("cone_med","sound static cone at needed depth (median symptom)"),
                  ("ord_med","causal-distance-ordered slice until fix reached (median symptom)"),
                  ("pathf_best","files on causal path (nearest symptom)"),
                  ("cone_best","sound static cone (nearest symptom)"),
                  ("ord_best","ordered slice until fix reached (nearest symptom)")]:
      v=[x[key] for x in rows]
      print(f"  {lab:62} median {med(v):8.0f}  p25 {q(v,.25):7.0f}  p75 {q(v,.75):7.0f}")
  print("k (cycles from fix to symptom): nearest", sorted({x['kmin'] for x in rows}), " median-symptom k median", med([x['kmed'] for x in rows]))
  r1=[x["d"]/x["ord_med"] for x in rows]; r2=[x["pathf_med"]/x["ord_med"] for x in rows]; r3=[x["rcfile"]/x["ord_med"] for x in rows]
  print(f"compression vs full design (median symptom): median {med(r1):.0f}x  p25 {q(r1,.25):.0f}x")
  print(f"vs reading files on causal path: median {med(r2):.1f}x;  ordered slice smaller than oracle fix-file in {sum(1 for x in r3 if x>1)}/{len(r3)} bugs")
  print(f"reachable observable outputs per bug: median {med([x['nout'] for x in rows])}")
  json.dump(rows, open("results/summary_rows.json","w"), indent=1)
  