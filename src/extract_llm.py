"""Schema-constrained LLM extraction. Requires OPENAI_API_KEY and an OpenAI-compatible endpoint."""
import os, json, argparse, time
from pathlib import Path
from openai import OpenAI
SCHEMA = {
 "type":"object","additionalProperties":False,
 "properties":{"claims":{"type":"array","items":{"type":"object","additionalProperties":False,
  "properties":{"subject":{"type":"string"},"subject_type":{"type":"string"},
   "predicate":{"type":"string"},"object":{"type":"string"},"object_type":{"type":"string"},
   "evidence":{"type":"string"}},"required":["subject","subject_type","predicate","object","object_type","evidence"]}}},
 "required":["claims"]}
ENTITY_TYPES=["EQUIPMENT","MATERIAL","PRODUCT","OPERATION","TOOL","PARAMETER","DEFECT","WORKSHOP","BATCH"]
RELATIONS=["обробляє","виготовляється_з","виконує","використовує","має_параметр","має_матеріал","застосовується_для","містить","спричиняє"]
PROMPT_VERSION="metal-detail-extract-v1"
def main():
 p=argparse.ArgumentParser();p.add_argument("--input",default="data/documents.jsonl");p.add_argument("--output",default="data/extraction/llm.jsonl");p.add_argument("--model",default=os.getenv("LLM_MODEL","gpt-4.1-mini"));a=p.parse_args()
 if not os.getenv("OPENAI_API_KEY"): raise SystemExit("Set OPENAI_API_KEY; this script does not silently simulate an LLM.")
 client=OpenAI()
 results=[]
 for line in open(a.input,encoding="utf-8"):
  d=json.loads(line); prompt=("Витягни лише прямо підтверджені зв'язки. Закриті типи сутностей: "+", ".join(ENTITY_TYPES)+". Відношення: "+", ".join(RELATIONS)+". Для кожного зв'язку наведи точну evidence-цитату. Не домислюй. Текст:\\n"+d["text"])
  raw=None
  for attempt in range(3):
   try:
    response=client.chat.completions.create(model=a.model,temperature=0,
      response_format={"type":"json_schema","json_schema":{"name":"claims","strict":True,"schema":SCHEMA}},
      messages=[{"role":"system","content":"You are a conservative information extraction annotator."},{"role":"user","content":prompt}])
    raw=response.choices[0].message.content; parsed=json.loads(raw); break
   except Exception:
    if attempt==2: raise
    time.sleep(1.5*(attempt+1))
  for c in parsed["claims"]:
   if c["subject_type"] not in ENTITY_TYPES or c["object_type"] not in ENTITY_TYPES or c["predicate"] not in RELATIONS: continue
   ev=c["evidence"]; off=d["text"].find(ev)
   if off<0: continue
   results.append({"doc_id":d["doc_id"],"text":ev,"subject":{"text":c["subject"],"type":c["subject_type"]},"predicate":c["predicate"],"object":{"text":c["object"],"type":c["object_type"]},"start":off,"end":off+len(ev),"evidence":ev,"provenance":{"method":"llm","model":a.model,"prompt_version":PROMPT_VERSION,"temperature":0,"attempts_max":3}})
 Path(a.output).parent.mkdir(parents=True,exist_ok=True)
 with open(a.output,"w",encoding="utf-8") as f:
  for x in results:f.write(json.dumps(x,ensure_ascii=False)+"\\n")
 print(f"Saved {len(results)} extractions")
if __name__=="__main__":main()
