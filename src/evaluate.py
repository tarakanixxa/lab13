import json, argparse
from collections import defaultdict
def read(p):
 return [json.loads(x) for x in open(p,encoding="utf-8") if x.strip()]
def key(x):
 return (x["doc_id"],x["subject"]["type"],x["subject"]["text"].strip().lower(),x["predicate"],x["object"]["type"],x["object"]["text"].strip().lower())
def main():
 ap=argparse.ArgumentParser();ap.add_argument("--gold",default="data/test.jsonl");ap.add_argument("--pred",required=True);ap.add_argument("--out",default="docs/extraction_eval.md");a=ap.parse_args()
 g=read(a.gold);p_all=read(a.pred);gold_docs={x["doc_id"] for x in g};p=[x for x in p_all if x["doc_id"] in gold_docs];gset={key(x) for x in g};pset={key(x) for x in p};tp=len(gset&pset);fp=len(pset-gset);fn=len(gset-pset)
 prec=tp/(tp+fp) if tp+fp else 0;rec=tp/(tp+fn) if tp+fn else 0;f1=2*prec*rec/(prec+rec) if prec+rec else 0
 lines=["# Evaluation (test split)","",f"- Gold: {len(gset)}; predicted: {len(pset)}; TP={tp}, FP={fp}, FN={fn}",f"- Precision={prec:.3f}; Recall={rec:.3f}; F1={f1:.3f}","","## By relation"]
 for rel in sorted({x["predicate"] for x in g}|{x["predicate"] for x in p}):
  gs={key(x) for x in g if x["predicate"]==rel}; ps={key(x) for x in p if x["predicate"]==rel}; t=len(gs&ps); fpos=len(ps-gs); fneg=len(gs-ps)
  pr=t/(t+fpos) if t+fpos else 0; rr=t/(t+fneg) if t+fneg else 0; ff=2*pr*rr/(pr+rr) if pr+rr else 0
  lines.append(f"| {rel} | {pr:.3f} | {rr:.3f} | {ff:.3f} |")
 lines.insert(lines.index("## By relation")+1,"| Relation | Precision | Recall | F1 |")
 lines.insert(lines.index("| Relation | Precision | Recall | F1 |")+1,"|---|---:|---:|---:|")
 lines += ["","## Unsupported evidence","Частка прогнозів без дослівного evidence у документі: обчисліть окремо за перевіркою `evidence in document_text`; цей скрипт оцінює triple-level exact match.","","## Cost","Вартість/документ залежить від фактичного тарифу моделі та usage API; внесіть токени й ціну з відповіді провайдера. Для rules — 0 API USD (не враховує CPU/розробку).",""]
 open(a.out,"w",encoding="utf-8").write("\n".join(lines))
 print("\n".join(lines))
if __name__=="__main__":main()
