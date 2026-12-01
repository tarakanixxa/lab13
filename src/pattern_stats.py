import json
from collections import Counter
rows=[json.loads(x) for x in open("data/gold.jsonl",encoding="utf-8")]
transactions={}
for x in rows:
 transactions.setdefault(x["doc_id"],set()).add(x["predicate"])
n=len(transactions); counts=Counter()
for items in transactions.values():
 for a in items: counts[(a,)]+=1
 for a in items:
  for b in items:
   if a!=b: counts[(a,b)]+=1
print("rule\\tsupport\\tconfidence\\tlift")
for (a,b),ab in sorted([(k,v) for k,v in counts.items() if len(k)==2]):
 sa=counts[(a,)]; sb=counts[(b,)]; support=ab/n; conf=ab/sa; lift=conf/(sb/n) if sb else 0
 print(f"{a} -> {b}\\t{support:.3f}\\t{conf:.3f}\\t{lift:.3f}")
