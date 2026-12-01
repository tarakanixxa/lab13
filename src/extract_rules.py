import json, re, argparse
from pathlib import Path

PATTERNS = [
 (re.compile(r"^(?P<s>.+?) обробляє (?P<o>.+?)\.$"), "EQUIPMENT","обробляє","PRODUCT"),
 (re.compile(r"^(?P<s>.+?) виготовляється з (?P<o>.+?)\.$"), "BATCH","виготовляється_з","MATERIAL"),
 (re.compile(r"^(?P<s>.+?) виконує операцію (?P<o>.+?)\.$"), "EQUIPMENT","виконує","OPERATION"),
 (re.compile(r"^Операція (?P<s>.+?) використовує інструмент (?P<o>.+?)\.$"), "OPERATION","використовує","TOOL"),
 (re.compile(r"^(?P<s>.+?) має параметр (?P<o>.+?)\.$"), "EQUIPMENT","має_параметр","PARAMETER"),
 (re.compile(r"^(?P<s>.+?) має матеріал (?P<o>.+?)\.$"), "PRODUCT","має_матеріал","MATERIAL"),
 (re.compile(r"^Інструмент (?P<s>.+?) застосовується для операції (?P<o>.+?)\.$"), "TOOL","застосовується_для","OPERATION"),
 (re.compile(r"^(?P<s>Механічний цех) містить обладнання (?P<o>.+?)\.$"), "WORKSHOP","містить","EQUIPMENT"),
]
def main():
 ap=argparse.ArgumentParser(); ap.add_argument("--input",default="data/documents.jsonl"); ap.add_argument("--output",default="data/extraction/rules.jsonl"); a=ap.parse_args()
 out=[]
 for line in open(a.input,encoding="utf-8"):
  d=json.loads(line); pos=0
  for sent in re.split(r"(?<=\.)\s+",d["text"]):
   if not sent: continue
   start=d["text"].find(sent,pos); end=start+len(sent); pos=end
   for rx,st,rel,ot in PATTERNS:
    m=rx.match(sent)
    if m:
     out.append({"doc_id":d["doc_id"],"text":sent,"subject":{"text":m.group("s"),"type":st},"predicate":rel,"object":{"text":m.group("o"),"type":ot},"start":start,"end":end,"evidence":sent,"provenance":{"method":"rules","version":"1.0","model":"regex-spaCy-ready"}}); break
 Path(a.output).parent.mkdir(parents=True,exist_ok=True)
 with open(a.output,"w",encoding="utf-8") as f:
  for x in out:f.write(json.dumps(x,ensure_ascii=False)+"\n")
 print(f"Saved {len(out)} extractions to {a.output}")
if __name__=="__main__":main()
