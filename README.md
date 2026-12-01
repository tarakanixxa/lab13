# ЛР13 — Domain Knowledge Hub: Metal-Detail

## Вміст
- `data/documents.jsonl` — 20 синтетичних документів.
- `data/gold.jsonl` — 160 тверджень; `dev.jsonl` 112; `test.jsonl` 48.
- `docs/extraction_schema.md`, `gold_card.md`, `extraction_eval.md`, `patterns.md`.
- `src/extract_rules.py` — шаблонний rules extractor.
- `src/extract_llm.py` — реальний OpenAI-compatible structured-output extractor; не симулює LLM.
- `src/evaluate.py`, `src/pattern_stats.py`.
- `data/graph_load.cypher` — команди для Neo4j Aura.
- `claims/claims.csv`, `llm_log/`.

## Запуск
Python 3.10+:
```bash
python -m venv .venv
source .venv/bin/activate
pip install -r requirements.txt
python src/extract_rules.py
python src/evaluate.py --gold data/test.jsonl --pred data/extraction/rules.jsonl
```
LLM:
```bash
export OPENAI_API_KEY="..."
export LLM_MODEL="gpt-4.1-mini"
python src/extract_llm.py
python src/evaluate.py --gold data/test.jsonl --pred data/extraction/llm.jsonl
```
LLM endpoint має підтримувати JSON Schema structured outputs. Скрипт робить до 3 спроб на документ (первинна + 2 повтори). Перевірте сумісність конкретної моделі/провайдера.

## Neo4j Aura
Відкрийте Neo4j Aura Query і виконайте `data/graph_load.cypher`. У граф завантажуються синтетичні gold-твердження як демонстраційні Evidence. Для production замініть їх на верифіковані результати екстракції та реальні джерела.

## Важливі обмеження академічної доброчесності
Корпус синтетичний; κ двох незалежних розмітників не виміряна; реальний LLM-виклик не виконувався; test-метрики, вартість і 10 помилок не вигадуються. Ці кроки явно позначені як невиконані до локального експерименту/людської перевірки.
