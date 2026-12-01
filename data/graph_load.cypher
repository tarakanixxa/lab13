// Metal-Detail Lab13 — synthetic gold assertions; execute in Neo4j Aura Query.
CREATE CONSTRAINT entity_key IF NOT EXISTS FOR (e:Entity) REQUIRE e.key IS UNIQUE;
CREATE CONSTRAINT evidence_id IF NOT EXISTS FOR (v:Evidence) REQUIRE v.id IS UNIQUE;

MERGE (s:Entity {key: 'EQUIPMENT:Токарний верстат ЧПК-01', type: 'EQUIPMENT', name: 'Токарний верстат ЧПК-01'})
MERGE (o:Entity {key: 'PRODUCT:PRODUCT', type: 'PRODUCT', name: 'PRODUCT'})
MERGE (v:Evidence {id: 'G0001'})
SET v.source = 'D001', v.offsetStart = 0, v.offsetEnd = 41, v.quote = 'Токарний верстат ЧПК-01 обробляє PRODUCT.', v.method = 'gold-synthetic', v.model = 'n/a', v.confidence = 1.0, v.synthetic = true
MERGE (s)-[r:ASSERTS {predicate: 'обробляє', evidence_id: 'G0001'}]->(o)
MERGE (v)-[:EVIDENCES_SUBJECT]->(s)
MERGE (v)-[:EVIDENCES_OBJECT]->(o);

MERGE (s:Entity {key: 'BATCH:Партія ВАЛ-100', type: 'BATCH', name: 'Партія ВАЛ-100'})
MERGE (o:Entity {key: 'MATERIAL:MATERIAL', type: 'MATERIAL', name: 'MATERIAL'})
MERGE (v:Evidence {id: 'G0002'})
SET v.source = 'D001', v.offsetStart = 42, v.offsetEnd = 83, v.quote = 'Партія ВАЛ-100 виготовляється з MATERIAL.', v.method = 'gold-synthetic', v.model = 'n/a', v.confidence = 1.0, v.synthetic = true
MERGE (s)-[r:ASSERTS {predicate: 'виготовляється_з', evidence_id: 'G0002'}]->(o)
MERGE (v)-[:EVIDENCES_SUBJECT]->(s)
MERGE (v)-[:EVIDENCES_OBJECT]->(o);

MERGE (s:Entity {key: 'EQUIPMENT:Токарний верстат ЧПК-01', type: 'EQUIPMENT', name: 'Токарний верстат ЧПК-01'})
MERGE (o:Entity {key: 'OPERATION:OPERATION', type: 'OPERATION', name: 'OPERATION'})
MERGE (v:Evidence {id: 'G0003'})
SET v.source = 'D001', v.offsetStart = 84, v.offsetEnd = 135, v.quote = 'Токарний верстат ЧПК-01 виконує операцію OPERATION.', v.method = 'gold-synthetic', v.model = 'n/a', v.confidence = 1.0, v.synthetic = true
MERGE (s)-[r:ASSERTS {predicate: 'виконує', evidence_id: 'G0003'}]->(o)
MERGE (v)-[:EVIDENCES_SUBJECT]->(s)
MERGE (v)-[:EVIDENCES_OBJECT]->(o);

MERGE (s:Entity {key: 'OPERATION:чорнове точіння', type: 'OPERATION', name: 'чорнове точіння'})
MERGE (o:Entity {key: 'TOOL:TOOL', type: 'TOOL', name: 'TOOL'})
MERGE (v:Evidence {id: 'G0004'})
SET v.source = 'D001', v.offsetStart = 136, v.offsetEnd = 190, v.quote = 'Операція чорнове точіння використовує інструмент TOOL.', v.method = 'gold-synthetic', v.model = 'n/a', v.confidence = 1.0, v.synthetic = true
MERGE (s)-[r:ASSERTS {predicate: 'використовує', evidence_id: 'G0004'}]->(o)
MERGE (v)-[:EVIDENCES_SUBJECT]->(s)
MERGE (v)-[:EVIDENCES_OBJECT]->(o);

MERGE (s:Entity {key: 'EQUIPMENT:Токарний верстат ЧПК-01', type: 'EQUIPMENT', name: 'Токарний верстат ЧПК-01'})
MERGE (o:Entity {key: 'PARAMETER:PARAMETER', type: 'PARAMETER', name: 'PARAMETER'})
MERGE (v:Evidence {id: 'G0005'})
SET v.source = 'D001', v.offsetStart = 191, v.offsetEnd = 238, v.quote = 'Токарний верстат ЧПК-01 має параметр PARAMETER.', v.method = 'gold-synthetic', v.model = 'n/a', v.confidence = 1.0, v.synthetic = true
MERGE (s)-[r:ASSERTS {predicate: 'має_параметр', evidence_id: 'G0005'}]->(o)
MERGE (v)-[:EVIDENCES_SUBJECT]->(s)
MERGE (v)-[:EVIDENCES_OBJECT]->(o);

MERGE (s:Entity {key: 'PRODUCT:вал із сталі 45', type: 'PRODUCT', name: 'вал із сталі 45'})
MERGE (o:Entity {key: 'MATERIAL:MATERIAL', type: 'MATERIAL', name: 'MATERIAL'})
MERGE (v:Evidence {id: 'G0006'})
SET v.source = 'D001', v.offsetStart = 239, v.offsetEnd = 277, v.quote = 'вал із сталі 45 має матеріал MATERIAL.', v.method = 'gold-synthetic', v.model = 'n/a', v.confidence = 1.0, v.synthetic = true
MERGE (s)-[r:ASSERTS {predicate: 'має_матеріал', evidence_id: 'G0006'}]->(o)
MERGE (v)-[:EVIDENCES_SUBJECT]->(s)
MERGE (v)-[:EVIDENCES_OBJECT]->(o);

MERGE (s:Entity {key: 'TOOL:різець CNMG', type: 'TOOL', name: 'різець CNMG'})
MERGE (o:Entity {key: 'OPERATION:OPERATION', type: 'OPERATION', name: 'OPERATION'})
MERGE (v:Evidence {id: 'G0007'})
SET v.source = 'D001', v.offsetStart = 278, v.offsetEnd = 339, v.quote = 'Інструмент різець CNMG застосовується для операції OPERATION.', v.method = 'gold-synthetic', v.model = 'n/a', v.confidence = 1.0, v.synthetic = true
MERGE (s)-[r:ASSERTS {predicate: 'застосовується_для', evidence_id: 'G0007'}]->(o)
MERGE (v)-[:EVIDENCES_SUBJECT]->(s)
MERGE (v)-[:EVIDENCES_OBJECT]->(o);

MERGE (s:Entity {key: 'WORKSHOP:Механічний цех', type: 'WORKSHOP', name: 'Механічний цех'})
MERGE (o:Entity {key: 'EQUIPMENT:EQUIPMENT', type: 'EQUIPMENT', name: 'EQUIPMENT'})
MERGE (v:Evidence {id: 'G0008'})
SET v.source = 'D001', v.offsetStart = 340, v.offsetEnd = 384, v.quote = 'Механічний цех містить обладнання EQUIPMENT.', v.method = 'gold-synthetic', v.model = 'n/a', v.confidence = 1.0, v.synthetic = true
MERGE (s)-[r:ASSERTS {predicate: 'містить', evidence_id: 'G0008'}]->(o)
MERGE (v)-[:EVIDENCES_SUBJECT]->(s)
MERGE (v)-[:EVIDENCES_OBJECT]->(o);

MERGE (s:Entity {key: 'EQUIPMENT:Токарний верстат ЧПК-02', type: 'EQUIPMENT', name: 'Токарний верстат ЧПК-02'})
MERGE (o:Entity {key: 'PRODUCT:PRODUCT', type: 'PRODUCT', name: 'PRODUCT'})
MERGE (v:Evidence {id: 'G0009'})
SET v.source = 'D002', v.offsetStart = 0, v.offsetEnd = 41, v.quote = 'Токарний верстат ЧПК-02 обробляє PRODUCT.', v.method = 'gold-synthetic', v.model = 'n/a', v.confidence = 1.0, v.synthetic = true
MERGE (s)-[r:ASSERTS {predicate: 'обробляє', evidence_id: 'G0009'}]->(o)
MERGE (v)-[:EVIDENCES_SUBJECT]->(s)
MERGE (v)-[:EVIDENCES_OBJECT]->(o);

MERGE (s:Entity {key: 'BATCH:Партія ВАЛ-101', type: 'BATCH', name: 'Партія ВАЛ-101'})
MERGE (o:Entity {key: 'MATERIAL:MATERIAL', type: 'MATERIAL', name: 'MATERIAL'})
MERGE (v:Evidence {id: 'G0010'})
SET v.source = 'D002', v.offsetStart = 42, v.offsetEnd = 83, v.quote = 'Партія ВАЛ-101 виготовляється з MATERIAL.', v.method = 'gold-synthetic', v.model = 'n/a', v.confidence = 1.0, v.synthetic = true
MERGE (s)-[r:ASSERTS {predicate: 'виготовляється_з', evidence_id: 'G0010'}]->(o)
MERGE (v)-[:EVIDENCES_SUBJECT]->(s)
MERGE (v)-[:EVIDENCES_OBJECT]->(o);

MERGE (s:Entity {key: 'EQUIPMENT:Токарний верстат ЧПК-02', type: 'EQUIPMENT', name: 'Токарний верстат ЧПК-02'})
MERGE (o:Entity {key: 'OPERATION:OPERATION', type: 'OPERATION', name: 'OPERATION'})
MERGE (v:Evidence {id: 'G0011'})
SET v.source = 'D002', v.offsetStart = 84, v.offsetEnd = 135, v.quote = 'Токарний верстат ЧПК-02 виконує операцію OPERATION.', v.method = 'gold-synthetic', v.model = 'n/a', v.confidence = 1.0, v.synthetic = true
MERGE (s)-[r:ASSERTS {predicate: 'виконує', evidence_id: 'G0011'}]->(o)
MERGE (v)-[:EVIDENCES_SUBJECT]->(s)
MERGE (v)-[:EVIDENCES_OBJECT]->(o);

MERGE (s:Entity {key: 'OPERATION:чистове точіння', type: 'OPERATION', name: 'чистове точіння'})
MERGE (o:Entity {key: 'TOOL:TOOL', type: 'TOOL', name: 'TOOL'})
MERGE (v:Evidence {id: 'G0012'})
SET v.source = 'D002', v.offsetStart = 136, v.offsetEnd = 190, v.quote = 'Операція чистове точіння використовує інструмент TOOL.', v.method = 'gold-synthetic', v.model = 'n/a', v.confidence = 1.0, v.synthetic = true
MERGE (s)-[r:ASSERTS {predicate: 'використовує', evidence_id: 'G0012'}]->(o)
MERGE (v)-[:EVIDENCES_SUBJECT]->(s)
MERGE (v)-[:EVIDENCES_OBJECT]->(o);

MERGE (s:Entity {key: 'EQUIPMENT:Токарний верстат ЧПК-02', type: 'EQUIPMENT', name: 'Токарний верстат ЧПК-02'})
MERGE (o:Entity {key: 'PARAMETER:PARAMETER', type: 'PARAMETER', name: 'PARAMETER'})
MERGE (v:Evidence {id: 'G0013'})
SET v.source = 'D002', v.offsetStart = 191, v.offsetEnd = 238, v.quote = 'Токарний верстат ЧПК-02 має параметр PARAMETER.', v.method = 'gold-synthetic', v.model = 'n/a', v.confidence = 1.0, v.synthetic = true
MERGE (s)-[r:ASSERTS {predicate: 'має_параметр', evidence_id: 'G0013'}]->(o)
MERGE (v)-[:EVIDENCES_SUBJECT]->(s)
MERGE (v)-[:EVIDENCES_OBJECT]->(o);

MERGE (s:Entity {key: 'PRODUCT:вал із сталі 45', type: 'PRODUCT', name: 'вал із сталі 45'})
MERGE (o:Entity {key: 'MATERIAL:MATERIAL', type: 'MATERIAL', name: 'MATERIAL'})
MERGE (v:Evidence {id: 'G0014'})
SET v.source = 'D002', v.offsetStart = 239, v.offsetEnd = 277, v.quote = 'вал із сталі 45 має матеріал MATERIAL.', v.method = 'gold-synthetic', v.model = 'n/a', v.confidence = 1.0, v.synthetic = true
MERGE (s)-[r:ASSERTS {predicate: 'має_матеріал', evidence_id: 'G0014'}]->(o)
MERGE (v)-[:EVIDENCES_SUBJECT]->(s)
MERGE (v)-[:EVIDENCES_OBJECT]->(o);

MERGE (s:Entity {key: 'TOOL:свердло Ø10', type: 'TOOL', name: 'свердло Ø10'})
MERGE (o:Entity {key: 'OPERATION:OPERATION', type: 'OPERATION', name: 'OPERATION'})
MERGE (v:Evidence {id: 'G0015'})
SET v.source = 'D002', v.offsetStart = 278, v.offsetEnd = 339, v.quote = 'Інструмент свердло Ø10 застосовується для операції OPERATION.', v.method = 'gold-synthetic', v.model = 'n/a', v.confidence = 1.0, v.synthetic = true
MERGE (s)-[r:ASSERTS {predicate: 'застосовується_для', evidence_id: 'G0015'}]->(o)
MERGE (v)-[:EVIDENCES_SUBJECT]->(s)
MERGE (v)-[:EVIDENCES_OBJECT]->(o);

MERGE (s:Entity {key: 'WORKSHOP:Механічний цех', type: 'WORKSHOP', name: 'Механічний цех'})
MERGE (o:Entity {key: 'EQUIPMENT:EQUIPMENT', type: 'EQUIPMENT', name: 'EQUIPMENT'})
MERGE (v:Evidence {id: 'G0016'})
SET v.source = 'D002', v.offsetStart = 340, v.offsetEnd = 384, v.quote = 'Механічний цех містить обладнання EQUIPMENT.', v.method = 'gold-synthetic', v.model = 'n/a', v.confidence = 1.0, v.synthetic = true
MERGE (s)-[r:ASSERTS {predicate: 'містить', evidence_id: 'G0016'}]->(o)
MERGE (v)-[:EVIDENCES_SUBJECT]->(s)
MERGE (v)-[:EVIDENCES_OBJECT]->(o);

MERGE (s:Entity {key: 'EQUIPMENT:Токарний верстат ЧПК-03', type: 'EQUIPMENT', name: 'Токарний верстат ЧПК-03'})
MERGE (o:Entity {key: 'PRODUCT:PRODUCT', type: 'PRODUCT', name: 'PRODUCT'})
MERGE (v:Evidence {id: 'G0017'})
SET v.source = 'D003', v.offsetStart = 0, v.offsetEnd = 41, v.quote = 'Токарний верстат ЧПК-03 обробляє PRODUCT.', v.method = 'gold-synthetic', v.model = 'n/a', v.confidence = 1.0, v.synthetic = true
MERGE (s)-[r:ASSERTS {predicate: 'обробляє', evidence_id: 'G0017'}]->(o)
MERGE (v)-[:EVIDENCES_SUBJECT]->(s)
MERGE (v)-[:EVIDENCES_OBJECT]->(o);

MERGE (s:Entity {key: 'BATCH:Партія ВАЛ-102', type: 'BATCH', name: 'Партія ВАЛ-102'})
MERGE (o:Entity {key: 'MATERIAL:MATERIAL', type: 'MATERIAL', name: 'MATERIAL'})
MERGE (v:Evidence {id: 'G0018'})
SET v.source = 'D003', v.offsetStart = 42, v.offsetEnd = 83, v.quote = 'Партія ВАЛ-102 виготовляється з MATERIAL.', v.method = 'gold-synthetic', v.model = 'n/a', v.confidence = 1.0, v.synthetic = true
MERGE (s)-[r:ASSERTS {predicate: 'виготовляється_з', evidence_id: 'G0018'}]->(o)
MERGE (v)-[:EVIDENCES_SUBJECT]->(s)
MERGE (v)-[:EVIDENCES_OBJECT]->(o);

MERGE (s:Entity {key: 'EQUIPMENT:Токарний верстат ЧПК-03', type: 'EQUIPMENT', name: 'Токарний верстат ЧПК-03'})
MERGE (o:Entity {key: 'OPERATION:OPERATION', type: 'OPERATION', name: 'OPERATION'})
MERGE (v:Evidence {id: 'G0019'})
SET v.source = 'D003', v.offsetStart = 84, v.offsetEnd = 135, v.quote = 'Токарний верстат ЧПК-03 виконує операцію OPERATION.', v.method = 'gold-synthetic', v.model = 'n/a', v.confidence = 1.0, v.synthetic = true
MERGE (s)-[r:ASSERTS {predicate: 'виконує', evidence_id: 'G0019'}]->(o)
MERGE (v)-[:EVIDENCES_SUBJECT]->(s)
MERGE (v)-[:EVIDENCES_OBJECT]->(o);

MERGE (s:Entity {key: 'OPERATION:свердління', type: 'OPERATION', name: 'свердління'})
MERGE (o:Entity {key: 'TOOL:TOOL', type: 'TOOL', name: 'TOOL'})
MERGE (v:Evidence {id: 'G0020'})
SET v.source = 'D003', v.offsetStart = 136, v.offsetEnd = 185, v.quote = 'Операція свердління використовує інструмент TOOL.', v.method = 'gold-synthetic', v.model = 'n/a', v.confidence = 1.0, v.synthetic = true
MERGE (s)-[r:ASSERTS {predicate: 'використовує', evidence_id: 'G0020'}]->(o)
MERGE (v)-[:EVIDENCES_SUBJECT]->(s)
MERGE (v)-[:EVIDENCES_OBJECT]->(o);

MERGE (s:Entity {key: 'EQUIPMENT:Токарний верстат ЧПК-03', type: 'EQUIPMENT', name: 'Токарний верстат ЧПК-03'})
MERGE (o:Entity {key: 'PARAMETER:PARAMETER', type: 'PARAMETER', name: 'PARAMETER'})
MERGE (v:Evidence {id: 'G0021'})
SET v.source = 'D003', v.offsetStart = 186, v.offsetEnd = 233, v.quote = 'Токарний верстат ЧПК-03 має параметр PARAMETER.', v.method = 'gold-synthetic', v.model = 'n/a', v.confidence = 1.0, v.synthetic = true
MERGE (s)-[r:ASSERTS {predicate: 'має_параметр', evidence_id: 'G0021'}]->(o)
MERGE (v)-[:EVIDENCES_SUBJECT]->(s)
MERGE (v)-[:EVIDENCES_OBJECT]->(o);

MERGE (s:Entity {key: 'PRODUCT:вал із сталі 45', type: 'PRODUCT', name: 'вал із сталі 45'})
MERGE (o:Entity {key: 'MATERIAL:MATERIAL', type: 'MATERIAL', name: 'MATERIAL'})
MERGE (v:Evidence {id: 'G0022'})
SET v.source = 'D003', v.offsetStart = 234, v.offsetEnd = 272, v.quote = 'вал із сталі 45 має матеріал MATERIAL.', v.method = 'gold-synthetic', v.model = 'n/a', v.confidence = 1.0, v.synthetic = true
MERGE (s)-[r:ASSERTS {predicate: 'має_матеріал', evidence_id: 'G0022'}]->(o)
MERGE (v)-[:EVIDENCES_SUBJECT]->(s)
MERGE (v)-[:EVIDENCES_OBJECT]->(o);

MERGE (s:Entity {key: 'TOOL:штангенциркуль', type: 'TOOL', name: 'штангенциркуль'})
MERGE (o:Entity {key: 'OPERATION:OPERATION', type: 'OPERATION', name: 'OPERATION'})
MERGE (v:Evidence {id: 'G0023'})
SET v.source = 'D003', v.offsetStart = 273, v.offsetEnd = 337, v.quote = 'Інструмент штангенциркуль застосовується для операції OPERATION.', v.method = 'gold-synthetic', v.model = 'n/a', v.confidence = 1.0, v.synthetic = true
MERGE (s)-[r:ASSERTS {predicate: 'застосовується_для', evidence_id: 'G0023'}]->(o)
MERGE (v)-[:EVIDENCES_SUBJECT]->(s)
MERGE (v)-[:EVIDENCES_OBJECT]->(o);

MERGE (s:Entity {key: 'WORKSHOP:Механічний цех', type: 'WORKSHOP', name: 'Механічний цех'})
MERGE (o:Entity {key: 'EQUIPMENT:EQUIPMENT', type: 'EQUIPMENT', name: 'EQUIPMENT'})
MERGE (v:Evidence {id: 'G0024'})
SET v.source = 'D003', v.offsetStart = 338, v.offsetEnd = 382, v.quote = 'Механічний цех містить обладнання EQUIPMENT.', v.method = 'gold-synthetic', v.model = 'n/a', v.confidence = 1.0, v.synthetic = true
MERGE (s)-[r:ASSERTS {predicate: 'містить', evidence_id: 'G0024'}]->(o)
MERGE (v)-[:EVIDENCES_SUBJECT]->(s)
MERGE (v)-[:EVIDENCES_OBJECT]->(o);

MERGE (s:Entity {key: 'EQUIPMENT:Токарний верстат ЧПК-04', type: 'EQUIPMENT', name: 'Токарний верстат ЧПК-04'})
MERGE (o:Entity {key: 'PRODUCT:PRODUCT', type: 'PRODUCT', name: 'PRODUCT'})
MERGE (v:Evidence {id: 'G0025'})
SET v.source = 'D004', v.offsetStart = 0, v.offsetEnd = 41, v.quote = 'Токарний верстат ЧПК-04 обробляє PRODUCT.', v.method = 'gold-synthetic', v.model = 'n/a', v.confidence = 1.0, v.synthetic = true
MERGE (s)-[r:ASSERTS {predicate: 'обробляє', evidence_id: 'G0025'}]->(o)
MERGE (v)-[:EVIDENCES_SUBJECT]->(s)
MERGE (v)-[:EVIDENCES_OBJECT]->(o);

MERGE (s:Entity {key: 'BATCH:Партія ВАЛ-103', type: 'BATCH', name: 'Партія ВАЛ-103'})
MERGE (o:Entity {key: 'MATERIAL:MATERIAL', type: 'MATERIAL', name: 'MATERIAL'})
MERGE (v:Evidence {id: 'G0026'})
SET v.source = 'D004', v.offsetStart = 42, v.offsetEnd = 83, v.quote = 'Партія ВАЛ-103 виготовляється з MATERIAL.', v.method = 'gold-synthetic', v.model = 'n/a', v.confidence = 1.0, v.synthetic = true
MERGE (s)-[r:ASSERTS {predicate: 'виготовляється_з', evidence_id: 'G0026'}]->(o)
MERGE (v)-[:EVIDENCES_SUBJECT]->(s)
MERGE (v)-[:EVIDENCES_OBJECT]->(o);

MERGE (s:Entity {key: 'EQUIPMENT:Токарний верстат ЧПК-04', type: 'EQUIPMENT', name: 'Токарний верстат ЧПК-04'})
MERGE (o:Entity {key: 'OPERATION:OPERATION', type: 'OPERATION', name: 'OPERATION'})
MERGE (v:Evidence {id: 'G0027'})
SET v.source = 'D004', v.offsetStart = 84, v.offsetEnd = 135, v.quote = 'Токарний верстат ЧПК-04 виконує операцію OPERATION.', v.method = 'gold-synthetic', v.model = 'n/a', v.confidence = 1.0, v.synthetic = true
MERGE (s)-[r:ASSERTS {predicate: 'виконує', evidence_id: 'G0027'}]->(o)
MERGE (v)-[:EVIDENCES_SUBJECT]->(s)
MERGE (v)-[:EVIDENCES_OBJECT]->(o);

MERGE (s:Entity {key: 'OPERATION:контроль розміру', type: 'OPERATION', name: 'контроль розміру'})
MERGE (o:Entity {key: 'TOOL:TOOL', type: 'TOOL', name: 'TOOL'})
MERGE (v:Evidence {id: 'G0028'})
SET v.source = 'D004', v.offsetStart = 136, v.offsetEnd = 191, v.quote = 'Операція контроль розміру використовує інструмент TOOL.', v.method = 'gold-synthetic', v.model = 'n/a', v.confidence = 1.0, v.synthetic = true
MERGE (s)-[r:ASSERTS {predicate: 'використовує', evidence_id: 'G0028'}]->(o)
MERGE (v)-[:EVIDENCES_SUBJECT]->(s)
MERGE (v)-[:EVIDENCES_OBJECT]->(o);

MERGE (s:Entity {key: 'EQUIPMENT:Токарний верстат ЧПК-04', type: 'EQUIPMENT', name: 'Токарний верстат ЧПК-04'})
MERGE (o:Entity {key: 'PARAMETER:PARAMETER', type: 'PARAMETER', name: 'PARAMETER'})
MERGE (v:Evidence {id: 'G0029'})
SET v.source = 'D004', v.offsetStart = 192, v.offsetEnd = 239, v.quote = 'Токарний верстат ЧПК-04 має параметр PARAMETER.', v.method = 'gold-synthetic', v.model = 'n/a', v.confidence = 1.0, v.synthetic = true
MERGE (s)-[r:ASSERTS {predicate: 'має_параметр', evidence_id: 'G0029'}]->(o)
MERGE (v)-[:EVIDENCES_SUBJECT]->(s)
MERGE (v)-[:EVIDENCES_OBJECT]->(o);

MERGE (s:Entity {key: 'PRODUCT:вал із сталі 45', type: 'PRODUCT', name: 'вал із сталі 45'})
MERGE (o:Entity {key: 'MATERIAL:MATERIAL', type: 'MATERIAL', name: 'MATERIAL'})
MERGE (v:Evidence {id: 'G0030'})
SET v.source = 'D004', v.offsetStart = 240, v.offsetEnd = 278, v.quote = 'вал із сталі 45 має матеріал MATERIAL.', v.method = 'gold-synthetic', v.model = 'n/a', v.confidence = 1.0, v.synthetic = true
MERGE (s)-[r:ASSERTS {predicate: 'має_матеріал', evidence_id: 'G0030'}]->(o)
MERGE (v)-[:EVIDENCES_SUBJECT]->(s)
MERGE (v)-[:EVIDENCES_OBJECT]->(o);

MERGE (s:Entity {key: 'TOOL:мікрометр', type: 'TOOL', name: 'мікрометр'})
MERGE (o:Entity {key: 'OPERATION:OPERATION', type: 'OPERATION', name: 'OPERATION'})
MERGE (v:Evidence {id: 'G0031'})
SET v.source = 'D004', v.offsetStart = 279, v.offsetEnd = 338, v.quote = 'Інструмент мікрометр застосовується для операції OPERATION.', v.method = 'gold-synthetic', v.model = 'n/a', v.confidence = 1.0, v.synthetic = true
MERGE (s)-[r:ASSERTS {predicate: 'застосовується_для', evidence_id: 'G0031'}]->(o)
MERGE (v)-[:EVIDENCES_SUBJECT]->(s)
MERGE (v)-[:EVIDENCES_OBJECT]->(o);

MERGE (s:Entity {key: 'WORKSHOP:Механічний цех', type: 'WORKSHOP', name: 'Механічний цех'})
MERGE (o:Entity {key: 'EQUIPMENT:EQUIPMENT', type: 'EQUIPMENT', name: 'EQUIPMENT'})
MERGE (v:Evidence {id: 'G0032'})
SET v.source = 'D004', v.offsetStart = 339, v.offsetEnd = 383, v.quote = 'Механічний цех містить обладнання EQUIPMENT.', v.method = 'gold-synthetic', v.model = 'n/a', v.confidence = 1.0, v.synthetic = true
MERGE (s)-[r:ASSERTS {predicate: 'містить', evidence_id: 'G0032'}]->(o)
MERGE (v)-[:EVIDENCES_SUBJECT]->(s)
MERGE (v)-[:EVIDENCES_OBJECT]->(o);

MERGE (s:Entity {key: 'EQUIPMENT:Токарний верстат ЧПК-01', type: 'EQUIPMENT', name: 'Токарний верстат ЧПК-01'})
MERGE (o:Entity {key: 'PRODUCT:PRODUCT', type: 'PRODUCT', name: 'PRODUCT'})
MERGE (v:Evidence {id: 'G0033'})
SET v.source = 'D005', v.offsetStart = 0, v.offsetEnd = 41, v.quote = 'Токарний верстат ЧПК-01 обробляє PRODUCT.', v.method = 'gold-synthetic', v.model = 'n/a', v.confidence = 1.0, v.synthetic = true
MERGE (s)-[r:ASSERTS {predicate: 'обробляє', evidence_id: 'G0033'}]->(o)
MERGE (v)-[:EVIDENCES_SUBJECT]->(s)
MERGE (v)-[:EVIDENCES_OBJECT]->(o);

MERGE (s:Entity {key: 'BATCH:Партія ВАЛ-104', type: 'BATCH', name: 'Партія ВАЛ-104'})
MERGE (o:Entity {key: 'MATERIAL:MATERIAL', type: 'MATERIAL', name: 'MATERIAL'})
MERGE (v:Evidence {id: 'G0034'})
SET v.source = 'D005', v.offsetStart = 42, v.offsetEnd = 83, v.quote = 'Партія ВАЛ-104 виготовляється з MATERIAL.', v.method = 'gold-synthetic', v.model = 'n/a', v.confidence = 1.0, v.synthetic = true
MERGE (s)-[r:ASSERTS {predicate: 'виготовляється_з', evidence_id: 'G0034'}]->(o)
MERGE (v)-[:EVIDENCES_SUBJECT]->(s)
MERGE (v)-[:EVIDENCES_OBJECT]->(o);

MERGE (s:Entity {key: 'EQUIPMENT:Токарний верстат ЧПК-01', type: 'EQUIPMENT', name: 'Токарний верстат ЧПК-01'})
MERGE (o:Entity {key: 'OPERATION:OPERATION', type: 'OPERATION', name: 'OPERATION'})
MERGE (v:Evidence {id: 'G0035'})
SET v.source = 'D005', v.offsetStart = 84, v.offsetEnd = 135, v.quote = 'Токарний верстат ЧПК-01 виконує операцію OPERATION.', v.method = 'gold-synthetic', v.model = 'n/a', v.confidence = 1.0, v.synthetic = true
MERGE (s)-[r:ASSERTS {predicate: 'виконує', evidence_id: 'G0035'}]->(o)
MERGE (v)-[:EVIDENCES_SUBJECT]->(s)
MERGE (v)-[:EVIDENCES_OBJECT]->(o);

MERGE (s:Entity {key: 'OPERATION:чорнове точіння', type: 'OPERATION', name: 'чорнове точіння'})
MERGE (o:Entity {key: 'TOOL:TOOL', type: 'TOOL', name: 'TOOL'})
MERGE (v:Evidence {id: 'G0036'})
SET v.source = 'D005', v.offsetStart = 136, v.offsetEnd = 190, v.quote = 'Операція чорнове точіння використовує інструмент TOOL.', v.method = 'gold-synthetic', v.model = 'n/a', v.confidence = 1.0, v.synthetic = true
MERGE (s)-[r:ASSERTS {predicate: 'використовує', evidence_id: 'G0036'}]->(o)
MERGE (v)-[:EVIDENCES_SUBJECT]->(s)
MERGE (v)-[:EVIDENCES_OBJECT]->(o);

MERGE (s:Entity {key: 'EQUIPMENT:Токарний верстат ЧПК-01', type: 'EQUIPMENT', name: 'Токарний верстат ЧПК-01'})
MERGE (o:Entity {key: 'PARAMETER:PARAMETER', type: 'PARAMETER', name: 'PARAMETER'})
MERGE (v:Evidence {id: 'G0037'})
SET v.source = 'D005', v.offsetStart = 191, v.offsetEnd = 238, v.quote = 'Токарний верстат ЧПК-01 має параметр PARAMETER.', v.method = 'gold-synthetic', v.model = 'n/a', v.confidence = 1.0, v.synthetic = true
MERGE (s)-[r:ASSERTS {predicate: 'має_параметр', evidence_id: 'G0037'}]->(o)
MERGE (v)-[:EVIDENCES_SUBJECT]->(s)
MERGE (v)-[:EVIDENCES_OBJECT]->(o);

MERGE (s:Entity {key: 'PRODUCT:вал із сталі 45', type: 'PRODUCT', name: 'вал із сталі 45'})
MERGE (o:Entity {key: 'MATERIAL:MATERIAL', type: 'MATERIAL', name: 'MATERIAL'})
MERGE (v:Evidence {id: 'G0038'})
SET v.source = 'D005', v.offsetStart = 239, v.offsetEnd = 277, v.quote = 'вал із сталі 45 має матеріал MATERIAL.', v.method = 'gold-synthetic', v.model = 'n/a', v.confidence = 1.0, v.synthetic = true
MERGE (s)-[r:ASSERTS {predicate: 'має_матеріал', evidence_id: 'G0038'}]->(o)
MERGE (v)-[:EVIDENCES_SUBJECT]->(s)
MERGE (v)-[:EVIDENCES_OBJECT]->(o);

MERGE (s:Entity {key: 'TOOL:різець CNMG', type: 'TOOL', name: 'різець CNMG'})
MERGE (o:Entity {key: 'OPERATION:OPERATION', type: 'OPERATION', name: 'OPERATION'})
MERGE (v:Evidence {id: 'G0039'})
SET v.source = 'D005', v.offsetStart = 278, v.offsetEnd = 339, v.quote = 'Інструмент різець CNMG застосовується для операції OPERATION.', v.method = 'gold-synthetic', v.model = 'n/a', v.confidence = 1.0, v.synthetic = true
MERGE (s)-[r:ASSERTS {predicate: 'застосовується_для', evidence_id: 'G0039'}]->(o)
MERGE (v)-[:EVIDENCES_SUBJECT]->(s)
MERGE (v)-[:EVIDENCES_OBJECT]->(o);

MERGE (s:Entity {key: 'WORKSHOP:Механічний цех', type: 'WORKSHOP', name: 'Механічний цех'})
MERGE (o:Entity {key: 'EQUIPMENT:EQUIPMENT', type: 'EQUIPMENT', name: 'EQUIPMENT'})
MERGE (v:Evidence {id: 'G0040'})
SET v.source = 'D005', v.offsetStart = 340, v.offsetEnd = 384, v.quote = 'Механічний цех містить обладнання EQUIPMENT.', v.method = 'gold-synthetic', v.model = 'n/a', v.confidence = 1.0, v.synthetic = true
MERGE (s)-[r:ASSERTS {predicate: 'містить', evidence_id: 'G0040'}]->(o)
MERGE (v)-[:EVIDENCES_SUBJECT]->(s)
MERGE (v)-[:EVIDENCES_OBJECT]->(o);

MERGE (s:Entity {key: 'EQUIPMENT:Токарний верстат ЧПК-02', type: 'EQUIPMENT', name: 'Токарний верстат ЧПК-02'})
MERGE (o:Entity {key: 'PRODUCT:PRODUCT', type: 'PRODUCT', name: 'PRODUCT'})
MERGE (v:Evidence {id: 'G0041'})
SET v.source = 'D006', v.offsetStart = 0, v.offsetEnd = 41, v.quote = 'Токарний верстат ЧПК-02 обробляє PRODUCT.', v.method = 'gold-synthetic', v.model = 'n/a', v.confidence = 1.0, v.synthetic = true
MERGE (s)-[r:ASSERTS {predicate: 'обробляє', evidence_id: 'G0041'}]->(o)
MERGE (v)-[:EVIDENCES_SUBJECT]->(s)
MERGE (v)-[:EVIDENCES_OBJECT]->(o);

MERGE (s:Entity {key: 'BATCH:Партія ВАЛ-105', type: 'BATCH', name: 'Партія ВАЛ-105'})
MERGE (o:Entity {key: 'MATERIAL:MATERIAL', type: 'MATERIAL', name: 'MATERIAL'})
MERGE (v:Evidence {id: 'G0042'})
SET v.source = 'D006', v.offsetStart = 42, v.offsetEnd = 83, v.quote = 'Партія ВАЛ-105 виготовляється з MATERIAL.', v.method = 'gold-synthetic', v.model = 'n/a', v.confidence = 1.0, v.synthetic = true
MERGE (s)-[r:ASSERTS {predicate: 'виготовляється_з', evidence_id: 'G0042'}]->(o)
MERGE (v)-[:EVIDENCES_SUBJECT]->(s)
MERGE (v)-[:EVIDENCES_OBJECT]->(o);

MERGE (s:Entity {key: 'EQUIPMENT:Токарний верстат ЧПК-02', type: 'EQUIPMENT', name: 'Токарний верстат ЧПК-02'})
MERGE (o:Entity {key: 'OPERATION:OPERATION', type: 'OPERATION', name: 'OPERATION'})
MERGE (v:Evidence {id: 'G0043'})
SET v.source = 'D006', v.offsetStart = 84, v.offsetEnd = 135, v.quote = 'Токарний верстат ЧПК-02 виконує операцію OPERATION.', v.method = 'gold-synthetic', v.model = 'n/a', v.confidence = 1.0, v.synthetic = true
MERGE (s)-[r:ASSERTS {predicate: 'виконує', evidence_id: 'G0043'}]->(o)
MERGE (v)-[:EVIDENCES_SUBJECT]->(s)
MERGE (v)-[:EVIDENCES_OBJECT]->(o);

MERGE (s:Entity {key: 'OPERATION:чистове точіння', type: 'OPERATION', name: 'чистове точіння'})
MERGE (o:Entity {key: 'TOOL:TOOL', type: 'TOOL', name: 'TOOL'})
MERGE (v:Evidence {id: 'G0044'})
SET v.source = 'D006', v.offsetStart = 136, v.offsetEnd = 190, v.quote = 'Операція чистове точіння використовує інструмент TOOL.', v.method = 'gold-synthetic', v.model = 'n/a', v.confidence = 1.0, v.synthetic = true
MERGE (s)-[r:ASSERTS {predicate: 'використовує', evidence_id: 'G0044'}]->(o)
MERGE (v)-[:EVIDENCES_SUBJECT]->(s)
MERGE (v)-[:EVIDENCES_OBJECT]->(o);

MERGE (s:Entity {key: 'EQUIPMENT:Токарний верстат ЧПК-02', type: 'EQUIPMENT', name: 'Токарний верстат ЧПК-02'})
MERGE (o:Entity {key: 'PARAMETER:PARAMETER', type: 'PARAMETER', name: 'PARAMETER'})
MERGE (v:Evidence {id: 'G0045'})
SET v.source = 'D006', v.offsetStart = 191, v.offsetEnd = 238, v.quote = 'Токарний верстат ЧПК-02 має параметр PARAMETER.', v.method = 'gold-synthetic', v.model = 'n/a', v.confidence = 1.0, v.synthetic = true
MERGE (s)-[r:ASSERTS {predicate: 'має_параметр', evidence_id: 'G0045'}]->(o)
MERGE (v)-[:EVIDENCES_SUBJECT]->(s)
MERGE (v)-[:EVIDENCES_OBJECT]->(o);

MERGE (s:Entity {key: 'PRODUCT:вал із сталі 45', type: 'PRODUCT', name: 'вал із сталі 45'})
MERGE (o:Entity {key: 'MATERIAL:MATERIAL', type: 'MATERIAL', name: 'MATERIAL'})
MERGE (v:Evidence {id: 'G0046'})
SET v.source = 'D006', v.offsetStart = 239, v.offsetEnd = 277, v.quote = 'вал із сталі 45 має матеріал MATERIAL.', v.method = 'gold-synthetic', v.model = 'n/a', v.confidence = 1.0, v.synthetic = true
MERGE (s)-[r:ASSERTS {predicate: 'має_матеріал', evidence_id: 'G0046'}]->(o)
MERGE (v)-[:EVIDENCES_SUBJECT]->(s)
MERGE (v)-[:EVIDENCES_OBJECT]->(o);

MERGE (s:Entity {key: 'TOOL:свердло Ø10', type: 'TOOL', name: 'свердло Ø10'})
MERGE (o:Entity {key: 'OPERATION:OPERATION', type: 'OPERATION', name: 'OPERATION'})
MERGE (v:Evidence {id: 'G0047'})
SET v.source = 'D006', v.offsetStart = 278, v.offsetEnd = 339, v.quote = 'Інструмент свердло Ø10 застосовується для операції OPERATION.', v.method = 'gold-synthetic', v.model = 'n/a', v.confidence = 1.0, v.synthetic = true
MERGE (s)-[r:ASSERTS {predicate: 'застосовується_для', evidence_id: 'G0047'}]->(o)
MERGE (v)-[:EVIDENCES_SUBJECT]->(s)
MERGE (v)-[:EVIDENCES_OBJECT]->(o);

MERGE (s:Entity {key: 'WORKSHOP:Механічний цех', type: 'WORKSHOP', name: 'Механічний цех'})
MERGE (o:Entity {key: 'EQUIPMENT:EQUIPMENT', type: 'EQUIPMENT', name: 'EQUIPMENT'})
MERGE (v:Evidence {id: 'G0048'})
SET v.source = 'D006', v.offsetStart = 340, v.offsetEnd = 384, v.quote = 'Механічний цех містить обладнання EQUIPMENT.', v.method = 'gold-synthetic', v.model = 'n/a', v.confidence = 1.0, v.synthetic = true
MERGE (s)-[r:ASSERTS {predicate: 'містить', evidence_id: 'G0048'}]->(o)
MERGE (v)-[:EVIDENCES_SUBJECT]->(s)
MERGE (v)-[:EVIDENCES_OBJECT]->(o);

MERGE (s:Entity {key: 'EQUIPMENT:Токарний верстат ЧПК-03', type: 'EQUIPMENT', name: 'Токарний верстат ЧПК-03'})
MERGE (o:Entity {key: 'PRODUCT:PRODUCT', type: 'PRODUCT', name: 'PRODUCT'})
MERGE (v:Evidence {id: 'G0049'})
SET v.source = 'D007', v.offsetStart = 0, v.offsetEnd = 41, v.quote = 'Токарний верстат ЧПК-03 обробляє PRODUCT.', v.method = 'gold-synthetic', v.model = 'n/a', v.confidence = 1.0, v.synthetic = true
MERGE (s)-[r:ASSERTS {predicate: 'обробляє', evidence_id: 'G0049'}]->(o)
MERGE (v)-[:EVIDENCES_SUBJECT]->(s)
MERGE (v)-[:EVIDENCES_OBJECT]->(o);

MERGE (s:Entity {key: 'BATCH:Партія ВАЛ-106', type: 'BATCH', name: 'Партія ВАЛ-106'})
MERGE (o:Entity {key: 'MATERIAL:MATERIAL', type: 'MATERIAL', name: 'MATERIAL'})
MERGE (v:Evidence {id: 'G0050'})
SET v.source = 'D007', v.offsetStart = 42, v.offsetEnd = 83, v.quote = 'Партія ВАЛ-106 виготовляється з MATERIAL.', v.method = 'gold-synthetic', v.model = 'n/a', v.confidence = 1.0, v.synthetic = true
MERGE (s)-[r:ASSERTS {predicate: 'виготовляється_з', evidence_id: 'G0050'}]->(o)
MERGE (v)-[:EVIDENCES_SUBJECT]->(s)
MERGE (v)-[:EVIDENCES_OBJECT]->(o);

MERGE (s:Entity {key: 'EQUIPMENT:Токарний верстат ЧПК-03', type: 'EQUIPMENT', name: 'Токарний верстат ЧПК-03'})
MERGE (o:Entity {key: 'OPERATION:OPERATION', type: 'OPERATION', name: 'OPERATION'})
MERGE (v:Evidence {id: 'G0051'})
SET v.source = 'D007', v.offsetStart = 84, v.offsetEnd = 135, v.quote = 'Токарний верстат ЧПК-03 виконує операцію OPERATION.', v.method = 'gold-synthetic', v.model = 'n/a', v.confidence = 1.0, v.synthetic = true
MERGE (s)-[r:ASSERTS {predicate: 'виконує', evidence_id: 'G0051'}]->(o)
MERGE (v)-[:EVIDENCES_SUBJECT]->(s)
MERGE (v)-[:EVIDENCES_OBJECT]->(o);

MERGE (s:Entity {key: 'OPERATION:свердління', type: 'OPERATION', name: 'свердління'})
MERGE (o:Entity {key: 'TOOL:TOOL', type: 'TOOL', name: 'TOOL'})
MERGE (v:Evidence {id: 'G0052'})
SET v.source = 'D007', v.offsetStart = 136, v.offsetEnd = 185, v.quote = 'Операція свердління використовує інструмент TOOL.', v.method = 'gold-synthetic', v.model = 'n/a', v.confidence = 1.0, v.synthetic = true
MERGE (s)-[r:ASSERTS {predicate: 'використовує', evidence_id: 'G0052'}]->(o)
MERGE (v)-[:EVIDENCES_SUBJECT]->(s)
MERGE (v)-[:EVIDENCES_OBJECT]->(o);

MERGE (s:Entity {key: 'EQUIPMENT:Токарний верстат ЧПК-03', type: 'EQUIPMENT', name: 'Токарний верстат ЧПК-03'})
MERGE (o:Entity {key: 'PARAMETER:PARAMETER', type: 'PARAMETER', name: 'PARAMETER'})
MERGE (v:Evidence {id: 'G0053'})
SET v.source = 'D007', v.offsetStart = 186, v.offsetEnd = 233, v.quote = 'Токарний верстат ЧПК-03 має параметр PARAMETER.', v.method = 'gold-synthetic', v.model = 'n/a', v.confidence = 1.0, v.synthetic = true
MERGE (s)-[r:ASSERTS {predicate: 'має_параметр', evidence_id: 'G0053'}]->(o)
MERGE (v)-[:EVIDENCES_SUBJECT]->(s)
MERGE (v)-[:EVIDENCES_OBJECT]->(o);

MERGE (s:Entity {key: 'PRODUCT:вал із сталі 45', type: 'PRODUCT', name: 'вал із сталі 45'})
MERGE (o:Entity {key: 'MATERIAL:MATERIAL', type: 'MATERIAL', name: 'MATERIAL'})
MERGE (v:Evidence {id: 'G0054'})
SET v.source = 'D007', v.offsetStart = 234, v.offsetEnd = 272, v.quote = 'вал із сталі 45 має матеріал MATERIAL.', v.method = 'gold-synthetic', v.model = 'n/a', v.confidence = 1.0, v.synthetic = true
MERGE (s)-[r:ASSERTS {predicate: 'має_матеріал', evidence_id: 'G0054'}]->(o)
MERGE (v)-[:EVIDENCES_SUBJECT]->(s)
MERGE (v)-[:EVIDENCES_OBJECT]->(o);

MERGE (s:Entity {key: 'TOOL:штангенциркуль', type: 'TOOL', name: 'штангенциркуль'})
MERGE (o:Entity {key: 'OPERATION:OPERATION', type: 'OPERATION', name: 'OPERATION'})
MERGE (v:Evidence {id: 'G0055'})
SET v.source = 'D007', v.offsetStart = 273, v.offsetEnd = 337, v.quote = 'Інструмент штангенциркуль застосовується для операції OPERATION.', v.method = 'gold-synthetic', v.model = 'n/a', v.confidence = 1.0, v.synthetic = true
MERGE (s)-[r:ASSERTS {predicate: 'застосовується_для', evidence_id: 'G0055'}]->(o)
MERGE (v)-[:EVIDENCES_SUBJECT]->(s)
MERGE (v)-[:EVIDENCES_OBJECT]->(o);

MERGE (s:Entity {key: 'WORKSHOP:Механічний цех', type: 'WORKSHOP', name: 'Механічний цех'})
MERGE (o:Entity {key: 'EQUIPMENT:EQUIPMENT', type: 'EQUIPMENT', name: 'EQUIPMENT'})
MERGE (v:Evidence {id: 'G0056'})
SET v.source = 'D007', v.offsetStart = 338, v.offsetEnd = 382, v.quote = 'Механічний цех містить обладнання EQUIPMENT.', v.method = 'gold-synthetic', v.model = 'n/a', v.confidence = 1.0, v.synthetic = true
MERGE (s)-[r:ASSERTS {predicate: 'містить', evidence_id: 'G0056'}]->(o)
MERGE (v)-[:EVIDENCES_SUBJECT]->(s)
MERGE (v)-[:EVIDENCES_OBJECT]->(o);

MERGE (s:Entity {key: 'EQUIPMENT:Токарний верстат ЧПК-04', type: 'EQUIPMENT', name: 'Токарний верстат ЧПК-04'})
MERGE (o:Entity {key: 'PRODUCT:PRODUCT', type: 'PRODUCT', name: 'PRODUCT'})
MERGE (v:Evidence {id: 'G0057'})
SET v.source = 'D008', v.offsetStart = 0, v.offsetEnd = 41, v.quote = 'Токарний верстат ЧПК-04 обробляє PRODUCT.', v.method = 'gold-synthetic', v.model = 'n/a', v.confidence = 1.0, v.synthetic = true
MERGE (s)-[r:ASSERTS {predicate: 'обробляє', evidence_id: 'G0057'}]->(o)
MERGE (v)-[:EVIDENCES_SUBJECT]->(s)
MERGE (v)-[:EVIDENCES_OBJECT]->(o);

MERGE (s:Entity {key: 'BATCH:Партія ВАЛ-107', type: 'BATCH', name: 'Партія ВАЛ-107'})
MERGE (o:Entity {key: 'MATERIAL:MATERIAL', type: 'MATERIAL', name: 'MATERIAL'})
MERGE (v:Evidence {id: 'G0058'})
SET v.source = 'D008', v.offsetStart = 42, v.offsetEnd = 83, v.quote = 'Партія ВАЛ-107 виготовляється з MATERIAL.', v.method = 'gold-synthetic', v.model = 'n/a', v.confidence = 1.0, v.synthetic = true
MERGE (s)-[r:ASSERTS {predicate: 'виготовляється_з', evidence_id: 'G0058'}]->(o)
MERGE (v)-[:EVIDENCES_SUBJECT]->(s)
MERGE (v)-[:EVIDENCES_OBJECT]->(o);

MERGE (s:Entity {key: 'EQUIPMENT:Токарний верстат ЧПК-04', type: 'EQUIPMENT', name: 'Токарний верстат ЧПК-04'})
MERGE (o:Entity {key: 'OPERATION:OPERATION', type: 'OPERATION', name: 'OPERATION'})
MERGE (v:Evidence {id: 'G0059'})
SET v.source = 'D008', v.offsetStart = 84, v.offsetEnd = 135, v.quote = 'Токарний верстат ЧПК-04 виконує операцію OPERATION.', v.method = 'gold-synthetic', v.model = 'n/a', v.confidence = 1.0, v.synthetic = true
MERGE (s)-[r:ASSERTS {predicate: 'виконує', evidence_id: 'G0059'}]->(o)
MERGE (v)-[:EVIDENCES_SUBJECT]->(s)
MERGE (v)-[:EVIDENCES_OBJECT]->(o);

MERGE (s:Entity {key: 'OPERATION:контроль розміру', type: 'OPERATION', name: 'контроль розміру'})
MERGE (o:Entity {key: 'TOOL:TOOL', type: 'TOOL', name: 'TOOL'})
MERGE (v:Evidence {id: 'G0060'})
SET v.source = 'D008', v.offsetStart = 136, v.offsetEnd = 191, v.quote = 'Операція контроль розміру використовує інструмент TOOL.', v.method = 'gold-synthetic', v.model = 'n/a', v.confidence = 1.0, v.synthetic = true
MERGE (s)-[r:ASSERTS {predicate: 'використовує', evidence_id: 'G0060'}]->(o)
MERGE (v)-[:EVIDENCES_SUBJECT]->(s)
MERGE (v)-[:EVIDENCES_OBJECT]->(o);

MERGE (s:Entity {key: 'EQUIPMENT:Токарний верстат ЧПК-04', type: 'EQUIPMENT', name: 'Токарний верстат ЧПК-04'})
MERGE (o:Entity {key: 'PARAMETER:PARAMETER', type: 'PARAMETER', name: 'PARAMETER'})
MERGE (v:Evidence {id: 'G0061'})
SET v.source = 'D008', v.offsetStart = 192, v.offsetEnd = 239, v.quote = 'Токарний верстат ЧПК-04 має параметр PARAMETER.', v.method = 'gold-synthetic', v.model = 'n/a', v.confidence = 1.0, v.synthetic = true
MERGE (s)-[r:ASSERTS {predicate: 'має_параметр', evidence_id: 'G0061'}]->(o)
MERGE (v)-[:EVIDENCES_SUBJECT]->(s)
MERGE (v)-[:EVIDENCES_OBJECT]->(o);

MERGE (s:Entity {key: 'PRODUCT:вал із сталі 45', type: 'PRODUCT', name: 'вал із сталі 45'})
MERGE (o:Entity {key: 'MATERIAL:MATERIAL', type: 'MATERIAL', name: 'MATERIAL'})
MERGE (v:Evidence {id: 'G0062'})
SET v.source = 'D008', v.offsetStart = 240, v.offsetEnd = 278, v.quote = 'вал із сталі 45 має матеріал MATERIAL.', v.method = 'gold-synthetic', v.model = 'n/a', v.confidence = 1.0, v.synthetic = true
MERGE (s)-[r:ASSERTS {predicate: 'має_матеріал', evidence_id: 'G0062'}]->(o)
MERGE (v)-[:EVIDENCES_SUBJECT]->(s)
MERGE (v)-[:EVIDENCES_OBJECT]->(o);

MERGE (s:Entity {key: 'TOOL:мікрометр', type: 'TOOL', name: 'мікрометр'})
MERGE (o:Entity {key: 'OPERATION:OPERATION', type: 'OPERATION', name: 'OPERATION'})
MERGE (v:Evidence {id: 'G0063'})
SET v.source = 'D008', v.offsetStart = 279, v.offsetEnd = 338, v.quote = 'Інструмент мікрометр застосовується для операції OPERATION.', v.method = 'gold-synthetic', v.model = 'n/a', v.confidence = 1.0, v.synthetic = true
MERGE (s)-[r:ASSERTS {predicate: 'застосовується_для', evidence_id: 'G0063'}]->(o)
MERGE (v)-[:EVIDENCES_SUBJECT]->(s)
MERGE (v)-[:EVIDENCES_OBJECT]->(o);

MERGE (s:Entity {key: 'WORKSHOP:Механічний цех', type: 'WORKSHOP', name: 'Механічний цех'})
MERGE (o:Entity {key: 'EQUIPMENT:EQUIPMENT', type: 'EQUIPMENT', name: 'EQUIPMENT'})
MERGE (v:Evidence {id: 'G0064'})
SET v.source = 'D008', v.offsetStart = 339, v.offsetEnd = 383, v.quote = 'Механічний цех містить обладнання EQUIPMENT.', v.method = 'gold-synthetic', v.model = 'n/a', v.confidence = 1.0, v.synthetic = true
MERGE (s)-[r:ASSERTS {predicate: 'містить', evidence_id: 'G0064'}]->(o)
MERGE (v)-[:EVIDENCES_SUBJECT]->(s)
MERGE (v)-[:EVIDENCES_OBJECT]->(o);

MERGE (s:Entity {key: 'EQUIPMENT:Токарний верстат ЧПК-01', type: 'EQUIPMENT', name: 'Токарний верстат ЧПК-01'})
MERGE (o:Entity {key: 'PRODUCT:PRODUCT', type: 'PRODUCT', name: 'PRODUCT'})
MERGE (v:Evidence {id: 'G0065'})
SET v.source = 'D009', v.offsetStart = 0, v.offsetEnd = 41, v.quote = 'Токарний верстат ЧПК-01 обробляє PRODUCT.', v.method = 'gold-synthetic', v.model = 'n/a', v.confidence = 1.0, v.synthetic = true
MERGE (s)-[r:ASSERTS {predicate: 'обробляє', evidence_id: 'G0065'}]->(o)
MERGE (v)-[:EVIDENCES_SUBJECT]->(s)
MERGE (v)-[:EVIDENCES_OBJECT]->(o);

MERGE (s:Entity {key: 'BATCH:Партія ВАЛ-108', type: 'BATCH', name: 'Партія ВАЛ-108'})
MERGE (o:Entity {key: 'MATERIAL:MATERIAL', type: 'MATERIAL', name: 'MATERIAL'})
MERGE (v:Evidence {id: 'G0066'})
SET v.source = 'D009', v.offsetStart = 42, v.offsetEnd = 83, v.quote = 'Партія ВАЛ-108 виготовляється з MATERIAL.', v.method = 'gold-synthetic', v.model = 'n/a', v.confidence = 1.0, v.synthetic = true
MERGE (s)-[r:ASSERTS {predicate: 'виготовляється_з', evidence_id: 'G0066'}]->(o)
MERGE (v)-[:EVIDENCES_SUBJECT]->(s)
MERGE (v)-[:EVIDENCES_OBJECT]->(o);

MERGE (s:Entity {key: 'EQUIPMENT:Токарний верстат ЧПК-01', type: 'EQUIPMENT', name: 'Токарний верстат ЧПК-01'})
MERGE (o:Entity {key: 'OPERATION:OPERATION', type: 'OPERATION', name: 'OPERATION'})
MERGE (v:Evidence {id: 'G0067'})
SET v.source = 'D009', v.offsetStart = 84, v.offsetEnd = 135, v.quote = 'Токарний верстат ЧПК-01 виконує операцію OPERATION.', v.method = 'gold-synthetic', v.model = 'n/a', v.confidence = 1.0, v.synthetic = true
MERGE (s)-[r:ASSERTS {predicate: 'виконує', evidence_id: 'G0067'}]->(o)
MERGE (v)-[:EVIDENCES_SUBJECT]->(s)
MERGE (v)-[:EVIDENCES_OBJECT]->(o);

MERGE (s:Entity {key: 'OPERATION:чорнове точіння', type: 'OPERATION', name: 'чорнове точіння'})
MERGE (o:Entity {key: 'TOOL:TOOL', type: 'TOOL', name: 'TOOL'})
MERGE (v:Evidence {id: 'G0068'})
SET v.source = 'D009', v.offsetStart = 136, v.offsetEnd = 190, v.quote = 'Операція чорнове точіння використовує інструмент TOOL.', v.method = 'gold-synthetic', v.model = 'n/a', v.confidence = 1.0, v.synthetic = true
MERGE (s)-[r:ASSERTS {predicate: 'використовує', evidence_id: 'G0068'}]->(o)
MERGE (v)-[:EVIDENCES_SUBJECT]->(s)
MERGE (v)-[:EVIDENCES_OBJECT]->(o);

MERGE (s:Entity {key: 'EQUIPMENT:Токарний верстат ЧПК-01', type: 'EQUIPMENT', name: 'Токарний верстат ЧПК-01'})
MERGE (o:Entity {key: 'PARAMETER:PARAMETER', type: 'PARAMETER', name: 'PARAMETER'})
MERGE (v:Evidence {id: 'G0069'})
SET v.source = 'D009', v.offsetStart = 191, v.offsetEnd = 238, v.quote = 'Токарний верстат ЧПК-01 має параметр PARAMETER.', v.method = 'gold-synthetic', v.model = 'n/a', v.confidence = 1.0, v.synthetic = true
MERGE (s)-[r:ASSERTS {predicate: 'має_параметр', evidence_id: 'G0069'}]->(o)
MERGE (v)-[:EVIDENCES_SUBJECT]->(s)
MERGE (v)-[:EVIDENCES_OBJECT]->(o);

MERGE (s:Entity {key: 'PRODUCT:вал із сталі 45', type: 'PRODUCT', name: 'вал із сталі 45'})
MERGE (o:Entity {key: 'MATERIAL:MATERIAL', type: 'MATERIAL', name: 'MATERIAL'})
MERGE (v:Evidence {id: 'G0070'})
SET v.source = 'D009', v.offsetStart = 239, v.offsetEnd = 277, v.quote = 'вал із сталі 45 має матеріал MATERIAL.', v.method = 'gold-synthetic', v.model = 'n/a', v.confidence = 1.0, v.synthetic = true
MERGE (s)-[r:ASSERTS {predicate: 'має_матеріал', evidence_id: 'G0070'}]->(o)
MERGE (v)-[:EVIDENCES_SUBJECT]->(s)
MERGE (v)-[:EVIDENCES_OBJECT]->(o);

MERGE (s:Entity {key: 'TOOL:різець CNMG', type: 'TOOL', name: 'різець CNMG'})
MERGE (o:Entity {key: 'OPERATION:OPERATION', type: 'OPERATION', name: 'OPERATION'})
MERGE (v:Evidence {id: 'G0071'})
SET v.source = 'D009', v.offsetStart = 278, v.offsetEnd = 339, v.quote = 'Інструмент різець CNMG застосовується для операції OPERATION.', v.method = 'gold-synthetic', v.model = 'n/a', v.confidence = 1.0, v.synthetic = true
MERGE (s)-[r:ASSERTS {predicate: 'застосовується_для', evidence_id: 'G0071'}]->(o)
MERGE (v)-[:EVIDENCES_SUBJECT]->(s)
MERGE (v)-[:EVIDENCES_OBJECT]->(o);

MERGE (s:Entity {key: 'WORKSHOP:Механічний цех', type: 'WORKSHOP', name: 'Механічний цех'})
MERGE (o:Entity {key: 'EQUIPMENT:EQUIPMENT', type: 'EQUIPMENT', name: 'EQUIPMENT'})
MERGE (v:Evidence {id: 'G0072'})
SET v.source = 'D009', v.offsetStart = 340, v.offsetEnd = 384, v.quote = 'Механічний цех містить обладнання EQUIPMENT.', v.method = 'gold-synthetic', v.model = 'n/a', v.confidence = 1.0, v.synthetic = true
MERGE (s)-[r:ASSERTS {predicate: 'містить', evidence_id: 'G0072'}]->(o)
MERGE (v)-[:EVIDENCES_SUBJECT]->(s)
MERGE (v)-[:EVIDENCES_OBJECT]->(o);

MERGE (s:Entity {key: 'EQUIPMENT:Токарний верстат ЧПК-02', type: 'EQUIPMENT', name: 'Токарний верстат ЧПК-02'})
MERGE (o:Entity {key: 'PRODUCT:PRODUCT', type: 'PRODUCT', name: 'PRODUCT'})
MERGE (v:Evidence {id: 'G0073'})
SET v.source = 'D010', v.offsetStart = 0, v.offsetEnd = 41, v.quote = 'Токарний верстат ЧПК-02 обробляє PRODUCT.', v.method = 'gold-synthetic', v.model = 'n/a', v.confidence = 1.0, v.synthetic = true
MERGE (s)-[r:ASSERTS {predicate: 'обробляє', evidence_id: 'G0073'}]->(o)
MERGE (v)-[:EVIDENCES_SUBJECT]->(s)
MERGE (v)-[:EVIDENCES_OBJECT]->(o);

MERGE (s:Entity {key: 'BATCH:Партія ВАЛ-109', type: 'BATCH', name: 'Партія ВАЛ-109'})
MERGE (o:Entity {key: 'MATERIAL:MATERIAL', type: 'MATERIAL', name: 'MATERIAL'})
MERGE (v:Evidence {id: 'G0074'})
SET v.source = 'D010', v.offsetStart = 42, v.offsetEnd = 83, v.quote = 'Партія ВАЛ-109 виготовляється з MATERIAL.', v.method = 'gold-synthetic', v.model = 'n/a', v.confidence = 1.0, v.synthetic = true
MERGE (s)-[r:ASSERTS {predicate: 'виготовляється_з', evidence_id: 'G0074'}]->(o)
MERGE (v)-[:EVIDENCES_SUBJECT]->(s)
MERGE (v)-[:EVIDENCES_OBJECT]->(o);

MERGE (s:Entity {key: 'EQUIPMENT:Токарний верстат ЧПК-02', type: 'EQUIPMENT', name: 'Токарний верстат ЧПК-02'})
MERGE (o:Entity {key: 'OPERATION:OPERATION', type: 'OPERATION', name: 'OPERATION'})
MERGE (v:Evidence {id: 'G0075'})
SET v.source = 'D010', v.offsetStart = 84, v.offsetEnd = 135, v.quote = 'Токарний верстат ЧПК-02 виконує операцію OPERATION.', v.method = 'gold-synthetic', v.model = 'n/a', v.confidence = 1.0, v.synthetic = true
MERGE (s)-[r:ASSERTS {predicate: 'виконує', evidence_id: 'G0075'}]->(o)
MERGE (v)-[:EVIDENCES_SUBJECT]->(s)
MERGE (v)-[:EVIDENCES_OBJECT]->(o);

MERGE (s:Entity {key: 'OPERATION:чистове точіння', type: 'OPERATION', name: 'чистове точіння'})
MERGE (o:Entity {key: 'TOOL:TOOL', type: 'TOOL', name: 'TOOL'})
MERGE (v:Evidence {id: 'G0076'})
SET v.source = 'D010', v.offsetStart = 136, v.offsetEnd = 190, v.quote = 'Операція чистове точіння використовує інструмент TOOL.', v.method = 'gold-synthetic', v.model = 'n/a', v.confidence = 1.0, v.synthetic = true
MERGE (s)-[r:ASSERTS {predicate: 'використовує', evidence_id: 'G0076'}]->(o)
MERGE (v)-[:EVIDENCES_SUBJECT]->(s)
MERGE (v)-[:EVIDENCES_OBJECT]->(o);

MERGE (s:Entity {key: 'EQUIPMENT:Токарний верстат ЧПК-02', type: 'EQUIPMENT', name: 'Токарний верстат ЧПК-02'})
MERGE (o:Entity {key: 'PARAMETER:PARAMETER', type: 'PARAMETER', name: 'PARAMETER'})
MERGE (v:Evidence {id: 'G0077'})
SET v.source = 'D010', v.offsetStart = 191, v.offsetEnd = 238, v.quote = 'Токарний верстат ЧПК-02 має параметр PARAMETER.', v.method = 'gold-synthetic', v.model = 'n/a', v.confidence = 1.0, v.synthetic = true
MERGE (s)-[r:ASSERTS {predicate: 'має_параметр', evidence_id: 'G0077'}]->(o)
MERGE (v)-[:EVIDENCES_SUBJECT]->(s)
MERGE (v)-[:EVIDENCES_OBJECT]->(o);

MERGE (s:Entity {key: 'PRODUCT:вал із сталі 45', type: 'PRODUCT', name: 'вал із сталі 45'})
MERGE (o:Entity {key: 'MATERIAL:MATERIAL', type: 'MATERIAL', name: 'MATERIAL'})
MERGE (v:Evidence {id: 'G0078'})
SET v.source = 'D010', v.offsetStart = 239, v.offsetEnd = 277, v.quote = 'вал із сталі 45 має матеріал MATERIAL.', v.method = 'gold-synthetic', v.model = 'n/a', v.confidence = 1.0, v.synthetic = true
MERGE (s)-[r:ASSERTS {predicate: 'має_матеріал', evidence_id: 'G0078'}]->(o)
MERGE (v)-[:EVIDENCES_SUBJECT]->(s)
MERGE (v)-[:EVIDENCES_OBJECT]->(o);

MERGE (s:Entity {key: 'TOOL:свердло Ø10', type: 'TOOL', name: 'свердло Ø10'})
MERGE (o:Entity {key: 'OPERATION:OPERATION', type: 'OPERATION', name: 'OPERATION'})
MERGE (v:Evidence {id: 'G0079'})
SET v.source = 'D010', v.offsetStart = 278, v.offsetEnd = 339, v.quote = 'Інструмент свердло Ø10 застосовується для операції OPERATION.', v.method = 'gold-synthetic', v.model = 'n/a', v.confidence = 1.0, v.synthetic = true
MERGE (s)-[r:ASSERTS {predicate: 'застосовується_для', evidence_id: 'G0079'}]->(o)
MERGE (v)-[:EVIDENCES_SUBJECT]->(s)
MERGE (v)-[:EVIDENCES_OBJECT]->(o);

MERGE (s:Entity {key: 'WORKSHOP:Механічний цех', type: 'WORKSHOP', name: 'Механічний цех'})
MERGE (o:Entity {key: 'EQUIPMENT:EQUIPMENT', type: 'EQUIPMENT', name: 'EQUIPMENT'})
MERGE (v:Evidence {id: 'G0080'})
SET v.source = 'D010', v.offsetStart = 340, v.offsetEnd = 384, v.quote = 'Механічний цех містить обладнання EQUIPMENT.', v.method = 'gold-synthetic', v.model = 'n/a', v.confidence = 1.0, v.synthetic = true
MERGE (s)-[r:ASSERTS {predicate: 'містить', evidence_id: 'G0080'}]->(o)
MERGE (v)-[:EVIDENCES_SUBJECT]->(s)
MERGE (v)-[:EVIDENCES_OBJECT]->(o);

MERGE (s:Entity {key: 'EQUIPMENT:Токарний верстат ЧПК-03', type: 'EQUIPMENT', name: 'Токарний верстат ЧПК-03'})
MERGE (o:Entity {key: 'PRODUCT:PRODUCT', type: 'PRODUCT', name: 'PRODUCT'})
MERGE (v:Evidence {id: 'G0081'})
SET v.source = 'D011', v.offsetStart = 0, v.offsetEnd = 41, v.quote = 'Токарний верстат ЧПК-03 обробляє PRODUCT.', v.method = 'gold-synthetic', v.model = 'n/a', v.confidence = 1.0, v.synthetic = true
MERGE (s)-[r:ASSERTS {predicate: 'обробляє', evidence_id: 'G0081'}]->(o)
MERGE (v)-[:EVIDENCES_SUBJECT]->(s)
MERGE (v)-[:EVIDENCES_OBJECT]->(o);

MERGE (s:Entity {key: 'BATCH:Партія ВАЛ-110', type: 'BATCH', name: 'Партія ВАЛ-110'})
MERGE (o:Entity {key: 'MATERIAL:MATERIAL', type: 'MATERIAL', name: 'MATERIAL'})
MERGE (v:Evidence {id: 'G0082'})
SET v.source = 'D011', v.offsetStart = 42, v.offsetEnd = 83, v.quote = 'Партія ВАЛ-110 виготовляється з MATERIAL.', v.method = 'gold-synthetic', v.model = 'n/a', v.confidence = 1.0, v.synthetic = true
MERGE (s)-[r:ASSERTS {predicate: 'виготовляється_з', evidence_id: 'G0082'}]->(o)
MERGE (v)-[:EVIDENCES_SUBJECT]->(s)
MERGE (v)-[:EVIDENCES_OBJECT]->(o);

MERGE (s:Entity {key: 'EQUIPMENT:Токарний верстат ЧПК-03', type: 'EQUIPMENT', name: 'Токарний верстат ЧПК-03'})
MERGE (o:Entity {key: 'OPERATION:OPERATION', type: 'OPERATION', name: 'OPERATION'})
MERGE (v:Evidence {id: 'G0083'})
SET v.source = 'D011', v.offsetStart = 84, v.offsetEnd = 135, v.quote = 'Токарний верстат ЧПК-03 виконує операцію OPERATION.', v.method = 'gold-synthetic', v.model = 'n/a', v.confidence = 1.0, v.synthetic = true
MERGE (s)-[r:ASSERTS {predicate: 'виконує', evidence_id: 'G0083'}]->(o)
MERGE (v)-[:EVIDENCES_SUBJECT]->(s)
MERGE (v)-[:EVIDENCES_OBJECT]->(o);

MERGE (s:Entity {key: 'OPERATION:свердління', type: 'OPERATION', name: 'свердління'})
MERGE (o:Entity {key: 'TOOL:TOOL', type: 'TOOL', name: 'TOOL'})
MERGE (v:Evidence {id: 'G0084'})
SET v.source = 'D011', v.offsetStart = 136, v.offsetEnd = 185, v.quote = 'Операція свердління використовує інструмент TOOL.', v.method = 'gold-synthetic', v.model = 'n/a', v.confidence = 1.0, v.synthetic = true
MERGE (s)-[r:ASSERTS {predicate: 'використовує', evidence_id: 'G0084'}]->(o)
MERGE (v)-[:EVIDENCES_SUBJECT]->(s)
MERGE (v)-[:EVIDENCES_OBJECT]->(o);

MERGE (s:Entity {key: 'EQUIPMENT:Токарний верстат ЧПК-03', type: 'EQUIPMENT', name: 'Токарний верстат ЧПК-03'})
MERGE (o:Entity {key: 'PARAMETER:PARAMETER', type: 'PARAMETER', name: 'PARAMETER'})
MERGE (v:Evidence {id: 'G0085'})
SET v.source = 'D011', v.offsetStart = 186, v.offsetEnd = 233, v.quote = 'Токарний верстат ЧПК-03 має параметр PARAMETER.', v.method = 'gold-synthetic', v.model = 'n/a', v.confidence = 1.0, v.synthetic = true
MERGE (s)-[r:ASSERTS {predicate: 'має_параметр', evidence_id: 'G0085'}]->(o)
MERGE (v)-[:EVIDENCES_SUBJECT]->(s)
MERGE (v)-[:EVIDENCES_OBJECT]->(o);

MERGE (s:Entity {key: 'PRODUCT:вал із сталі 45', type: 'PRODUCT', name: 'вал із сталі 45'})
MERGE (o:Entity {key: 'MATERIAL:MATERIAL', type: 'MATERIAL', name: 'MATERIAL'})
MERGE (v:Evidence {id: 'G0086'})
SET v.source = 'D011', v.offsetStart = 234, v.offsetEnd = 272, v.quote = 'вал із сталі 45 має матеріал MATERIAL.', v.method = 'gold-synthetic', v.model = 'n/a', v.confidence = 1.0, v.synthetic = true
MERGE (s)-[r:ASSERTS {predicate: 'має_матеріал', evidence_id: 'G0086'}]->(o)
MERGE (v)-[:EVIDENCES_SUBJECT]->(s)
MERGE (v)-[:EVIDENCES_OBJECT]->(o);

MERGE (s:Entity {key: 'TOOL:штангенциркуль', type: 'TOOL', name: 'штангенциркуль'})
MERGE (o:Entity {key: 'OPERATION:OPERATION', type: 'OPERATION', name: 'OPERATION'})
MERGE (v:Evidence {id: 'G0087'})
SET v.source = 'D011', v.offsetStart = 273, v.offsetEnd = 337, v.quote = 'Інструмент штангенциркуль застосовується для операції OPERATION.', v.method = 'gold-synthetic', v.model = 'n/a', v.confidence = 1.0, v.synthetic = true
MERGE (s)-[r:ASSERTS {predicate: 'застосовується_для', evidence_id: 'G0087'}]->(o)
MERGE (v)-[:EVIDENCES_SUBJECT]->(s)
MERGE (v)-[:EVIDENCES_OBJECT]->(o);

MERGE (s:Entity {key: 'WORKSHOP:Механічний цех', type: 'WORKSHOP', name: 'Механічний цех'})
MERGE (o:Entity {key: 'EQUIPMENT:EQUIPMENT', type: 'EQUIPMENT', name: 'EQUIPMENT'})
MERGE (v:Evidence {id: 'G0088'})
SET v.source = 'D011', v.offsetStart = 338, v.offsetEnd = 382, v.quote = 'Механічний цех містить обладнання EQUIPMENT.', v.method = 'gold-synthetic', v.model = 'n/a', v.confidence = 1.0, v.synthetic = true
MERGE (s)-[r:ASSERTS {predicate: 'містить', evidence_id: 'G0088'}]->(o)
MERGE (v)-[:EVIDENCES_SUBJECT]->(s)
MERGE (v)-[:EVIDENCES_OBJECT]->(o);

MERGE (s:Entity {key: 'EQUIPMENT:Токарний верстат ЧПК-04', type: 'EQUIPMENT', name: 'Токарний верстат ЧПК-04'})
MERGE (o:Entity {key: 'PRODUCT:PRODUCT', type: 'PRODUCT', name: 'PRODUCT'})
MERGE (v:Evidence {id: 'G0089'})
SET v.source = 'D012', v.offsetStart = 0, v.offsetEnd = 41, v.quote = 'Токарний верстат ЧПК-04 обробляє PRODUCT.', v.method = 'gold-synthetic', v.model = 'n/a', v.confidence = 1.0, v.synthetic = true
MERGE (s)-[r:ASSERTS {predicate: 'обробляє', evidence_id: 'G0089'}]->(o)
MERGE (v)-[:EVIDENCES_SUBJECT]->(s)
MERGE (v)-[:EVIDENCES_OBJECT]->(o);

MERGE (s:Entity {key: 'BATCH:Партія ВАЛ-111', type: 'BATCH', name: 'Партія ВАЛ-111'})
MERGE (o:Entity {key: 'MATERIAL:MATERIAL', type: 'MATERIAL', name: 'MATERIAL'})
MERGE (v:Evidence {id: 'G0090'})
SET v.source = 'D012', v.offsetStart = 42, v.offsetEnd = 83, v.quote = 'Партія ВАЛ-111 виготовляється з MATERIAL.', v.method = 'gold-synthetic', v.model = 'n/a', v.confidence = 1.0, v.synthetic = true
MERGE (s)-[r:ASSERTS {predicate: 'виготовляється_з', evidence_id: 'G0090'}]->(o)
MERGE (v)-[:EVIDENCES_SUBJECT]->(s)
MERGE (v)-[:EVIDENCES_OBJECT]->(o);

MERGE (s:Entity {key: 'EQUIPMENT:Токарний верстат ЧПК-04', type: 'EQUIPMENT', name: 'Токарний верстат ЧПК-04'})
MERGE (o:Entity {key: 'OPERATION:OPERATION', type: 'OPERATION', name: 'OPERATION'})
MERGE (v:Evidence {id: 'G0091'})
SET v.source = 'D012', v.offsetStart = 84, v.offsetEnd = 135, v.quote = 'Токарний верстат ЧПК-04 виконує операцію OPERATION.', v.method = 'gold-synthetic', v.model = 'n/a', v.confidence = 1.0, v.synthetic = true
MERGE (s)-[r:ASSERTS {predicate: 'виконує', evidence_id: 'G0091'}]->(o)
MERGE (v)-[:EVIDENCES_SUBJECT]->(s)
MERGE (v)-[:EVIDENCES_OBJECT]->(o);

MERGE (s:Entity {key: 'OPERATION:контроль розміру', type: 'OPERATION', name: 'контроль розміру'})
MERGE (o:Entity {key: 'TOOL:TOOL', type: 'TOOL', name: 'TOOL'})
MERGE (v:Evidence {id: 'G0092'})
SET v.source = 'D012', v.offsetStart = 136, v.offsetEnd = 191, v.quote = 'Операція контроль розміру використовує інструмент TOOL.', v.method = 'gold-synthetic', v.model = 'n/a', v.confidence = 1.0, v.synthetic = true
MERGE (s)-[r:ASSERTS {predicate: 'використовує', evidence_id: 'G0092'}]->(o)
MERGE (v)-[:EVIDENCES_SUBJECT]->(s)
MERGE (v)-[:EVIDENCES_OBJECT]->(o);

MERGE (s:Entity {key: 'EQUIPMENT:Токарний верстат ЧПК-04', type: 'EQUIPMENT', name: 'Токарний верстат ЧПК-04'})
MERGE (o:Entity {key: 'PARAMETER:PARAMETER', type: 'PARAMETER', name: 'PARAMETER'})
MERGE (v:Evidence {id: 'G0093'})
SET v.source = 'D012', v.offsetStart = 192, v.offsetEnd = 239, v.quote = 'Токарний верстат ЧПК-04 має параметр PARAMETER.', v.method = 'gold-synthetic', v.model = 'n/a', v.confidence = 1.0, v.synthetic = true
MERGE (s)-[r:ASSERTS {predicate: 'має_параметр', evidence_id: 'G0093'}]->(o)
MERGE (v)-[:EVIDENCES_SUBJECT]->(s)
MERGE (v)-[:EVIDENCES_OBJECT]->(o);

MERGE (s:Entity {key: 'PRODUCT:вал із сталі 45', type: 'PRODUCT', name: 'вал із сталі 45'})
MERGE (o:Entity {key: 'MATERIAL:MATERIAL', type: 'MATERIAL', name: 'MATERIAL'})
MERGE (v:Evidence {id: 'G0094'})
SET v.source = 'D012', v.offsetStart = 240, v.offsetEnd = 278, v.quote = 'вал із сталі 45 має матеріал MATERIAL.', v.method = 'gold-synthetic', v.model = 'n/a', v.confidence = 1.0, v.synthetic = true
MERGE (s)-[r:ASSERTS {predicate: 'має_матеріал', evidence_id: 'G0094'}]->(o)
MERGE (v)-[:EVIDENCES_SUBJECT]->(s)
MERGE (v)-[:EVIDENCES_OBJECT]->(o);

MERGE (s:Entity {key: 'TOOL:мікрометр', type: 'TOOL', name: 'мікрометр'})
MERGE (o:Entity {key: 'OPERATION:OPERATION', type: 'OPERATION', name: 'OPERATION'})
MERGE (v:Evidence {id: 'G0095'})
SET v.source = 'D012', v.offsetStart = 279, v.offsetEnd = 338, v.quote = 'Інструмент мікрометр застосовується для операції OPERATION.', v.method = 'gold-synthetic', v.model = 'n/a', v.confidence = 1.0, v.synthetic = true
MERGE (s)-[r:ASSERTS {predicate: 'застосовується_для', evidence_id: 'G0095'}]->(o)
MERGE (v)-[:EVIDENCES_SUBJECT]->(s)
MERGE (v)-[:EVIDENCES_OBJECT]->(o);

MERGE (s:Entity {key: 'WORKSHOP:Механічний цех', type: 'WORKSHOP', name: 'Механічний цех'})
MERGE (o:Entity {key: 'EQUIPMENT:EQUIPMENT', type: 'EQUIPMENT', name: 'EQUIPMENT'})
MERGE (v:Evidence {id: 'G0096'})
SET v.source = 'D012', v.offsetStart = 339, v.offsetEnd = 383, v.quote = 'Механічний цех містить обладнання EQUIPMENT.', v.method = 'gold-synthetic', v.model = 'n/a', v.confidence = 1.0, v.synthetic = true
MERGE (s)-[r:ASSERTS {predicate: 'містить', evidence_id: 'G0096'}]->(o)
MERGE (v)-[:EVIDENCES_SUBJECT]->(s)
MERGE (v)-[:EVIDENCES_OBJECT]->(o);

MERGE (s:Entity {key: 'EQUIPMENT:Токарний верстат ЧПК-01', type: 'EQUIPMENT', name: 'Токарний верстат ЧПК-01'})
MERGE (o:Entity {key: 'PRODUCT:PRODUCT', type: 'PRODUCT', name: 'PRODUCT'})
MERGE (v:Evidence {id: 'G0097'})
SET v.source = 'D013', v.offsetStart = 0, v.offsetEnd = 41, v.quote = 'Токарний верстат ЧПК-01 обробляє PRODUCT.', v.method = 'gold-synthetic', v.model = 'n/a', v.confidence = 1.0, v.synthetic = true
MERGE (s)-[r:ASSERTS {predicate: 'обробляє', evidence_id: 'G0097'}]->(o)
MERGE (v)-[:EVIDENCES_SUBJECT]->(s)
MERGE (v)-[:EVIDENCES_OBJECT]->(o);

MERGE (s:Entity {key: 'BATCH:Партія ВАЛ-112', type: 'BATCH', name: 'Партія ВАЛ-112'})
MERGE (o:Entity {key: 'MATERIAL:MATERIAL', type: 'MATERIAL', name: 'MATERIAL'})
MERGE (v:Evidence {id: 'G0098'})
SET v.source = 'D013', v.offsetStart = 42, v.offsetEnd = 83, v.quote = 'Партія ВАЛ-112 виготовляється з MATERIAL.', v.method = 'gold-synthetic', v.model = 'n/a', v.confidence = 1.0, v.synthetic = true
MERGE (s)-[r:ASSERTS {predicate: 'виготовляється_з', evidence_id: 'G0098'}]->(o)
MERGE (v)-[:EVIDENCES_SUBJECT]->(s)
MERGE (v)-[:EVIDENCES_OBJECT]->(o);

MERGE (s:Entity {key: 'EQUIPMENT:Токарний верстат ЧПК-01', type: 'EQUIPMENT', name: 'Токарний верстат ЧПК-01'})
MERGE (o:Entity {key: 'OPERATION:OPERATION', type: 'OPERATION', name: 'OPERATION'})
MERGE (v:Evidence {id: 'G0099'})
SET v.source = 'D013', v.offsetStart = 84, v.offsetEnd = 135, v.quote = 'Токарний верстат ЧПК-01 виконує операцію OPERATION.', v.method = 'gold-synthetic', v.model = 'n/a', v.confidence = 1.0, v.synthetic = true
MERGE (s)-[r:ASSERTS {predicate: 'виконує', evidence_id: 'G0099'}]->(o)
MERGE (v)-[:EVIDENCES_SUBJECT]->(s)
MERGE (v)-[:EVIDENCES_OBJECT]->(o);

MERGE (s:Entity {key: 'OPERATION:чорнове точіння', type: 'OPERATION', name: 'чорнове точіння'})
MERGE (o:Entity {key: 'TOOL:TOOL', type: 'TOOL', name: 'TOOL'})
MERGE (v:Evidence {id: 'G0100'})
SET v.source = 'D013', v.offsetStart = 136, v.offsetEnd = 190, v.quote = 'Операція чорнове точіння використовує інструмент TOOL.', v.method = 'gold-synthetic', v.model = 'n/a', v.confidence = 1.0, v.synthetic = true
MERGE (s)-[r:ASSERTS {predicate: 'використовує', evidence_id: 'G0100'}]->(o)
MERGE (v)-[:EVIDENCES_SUBJECT]->(s)
MERGE (v)-[:EVIDENCES_OBJECT]->(o);

MERGE (s:Entity {key: 'EQUIPMENT:Токарний верстат ЧПК-01', type: 'EQUIPMENT', name: 'Токарний верстат ЧПК-01'})
MERGE (o:Entity {key: 'PARAMETER:PARAMETER', type: 'PARAMETER', name: 'PARAMETER'})
MERGE (v:Evidence {id: 'G0101'})
SET v.source = 'D013', v.offsetStart = 191, v.offsetEnd = 238, v.quote = 'Токарний верстат ЧПК-01 має параметр PARAMETER.', v.method = 'gold-synthetic', v.model = 'n/a', v.confidence = 1.0, v.synthetic = true
MERGE (s)-[r:ASSERTS {predicate: 'має_параметр', evidence_id: 'G0101'}]->(o)
MERGE (v)-[:EVIDENCES_SUBJECT]->(s)
MERGE (v)-[:EVIDENCES_OBJECT]->(o);

MERGE (s:Entity {key: 'PRODUCT:вал із сталі 45', type: 'PRODUCT', name: 'вал із сталі 45'})
MERGE (o:Entity {key: 'MATERIAL:MATERIAL', type: 'MATERIAL', name: 'MATERIAL'})
MERGE (v:Evidence {id: 'G0102'})
SET v.source = 'D013', v.offsetStart = 239, v.offsetEnd = 277, v.quote = 'вал із сталі 45 має матеріал MATERIAL.', v.method = 'gold-synthetic', v.model = 'n/a', v.confidence = 1.0, v.synthetic = true
MERGE (s)-[r:ASSERTS {predicate: 'має_матеріал', evidence_id: 'G0102'}]->(o)
MERGE (v)-[:EVIDENCES_SUBJECT]->(s)
MERGE (v)-[:EVIDENCES_OBJECT]->(o);

MERGE (s:Entity {key: 'TOOL:різець CNMG', type: 'TOOL', name: 'різець CNMG'})
MERGE (o:Entity {key: 'OPERATION:OPERATION', type: 'OPERATION', name: 'OPERATION'})
MERGE (v:Evidence {id: 'G0103'})
SET v.source = 'D013', v.offsetStart = 278, v.offsetEnd = 339, v.quote = 'Інструмент різець CNMG застосовується для операції OPERATION.', v.method = 'gold-synthetic', v.model = 'n/a', v.confidence = 1.0, v.synthetic = true
MERGE (s)-[r:ASSERTS {predicate: 'застосовується_для', evidence_id: 'G0103'}]->(o)
MERGE (v)-[:EVIDENCES_SUBJECT]->(s)
MERGE (v)-[:EVIDENCES_OBJECT]->(o);

MERGE (s:Entity {key: 'WORKSHOP:Механічний цех', type: 'WORKSHOP', name: 'Механічний цех'})
MERGE (o:Entity {key: 'EQUIPMENT:EQUIPMENT', type: 'EQUIPMENT', name: 'EQUIPMENT'})
MERGE (v:Evidence {id: 'G0104'})
SET v.source = 'D013', v.offsetStart = 340, v.offsetEnd = 384, v.quote = 'Механічний цех містить обладнання EQUIPMENT.', v.method = 'gold-synthetic', v.model = 'n/a', v.confidence = 1.0, v.synthetic = true
MERGE (s)-[r:ASSERTS {predicate: 'містить', evidence_id: 'G0104'}]->(o)
MERGE (v)-[:EVIDENCES_SUBJECT]->(s)
MERGE (v)-[:EVIDENCES_OBJECT]->(o);

MERGE (s:Entity {key: 'EQUIPMENT:Токарний верстат ЧПК-02', type: 'EQUIPMENT', name: 'Токарний верстат ЧПК-02'})
MERGE (o:Entity {key: 'PRODUCT:PRODUCT', type: 'PRODUCT', name: 'PRODUCT'})
MERGE (v:Evidence {id: 'G0105'})
SET v.source = 'D014', v.offsetStart = 0, v.offsetEnd = 41, v.quote = 'Токарний верстат ЧПК-02 обробляє PRODUCT.', v.method = 'gold-synthetic', v.model = 'n/a', v.confidence = 1.0, v.synthetic = true
MERGE (s)-[r:ASSERTS {predicate: 'обробляє', evidence_id: 'G0105'}]->(o)
MERGE (v)-[:EVIDENCES_SUBJECT]->(s)
MERGE (v)-[:EVIDENCES_OBJECT]->(o);

MERGE (s:Entity {key: 'BATCH:Партія ВАЛ-113', type: 'BATCH', name: 'Партія ВАЛ-113'})
MERGE (o:Entity {key: 'MATERIAL:MATERIAL', type: 'MATERIAL', name: 'MATERIAL'})
MERGE (v:Evidence {id: 'G0106'})
SET v.source = 'D014', v.offsetStart = 42, v.offsetEnd = 83, v.quote = 'Партія ВАЛ-113 виготовляється з MATERIAL.', v.method = 'gold-synthetic', v.model = 'n/a', v.confidence = 1.0, v.synthetic = true
MERGE (s)-[r:ASSERTS {predicate: 'виготовляється_з', evidence_id: 'G0106'}]->(o)
MERGE (v)-[:EVIDENCES_SUBJECT]->(s)
MERGE (v)-[:EVIDENCES_OBJECT]->(o);

MERGE (s:Entity {key: 'EQUIPMENT:Токарний верстат ЧПК-02', type: 'EQUIPMENT', name: 'Токарний верстат ЧПК-02'})
MERGE (o:Entity {key: 'OPERATION:OPERATION', type: 'OPERATION', name: 'OPERATION'})
MERGE (v:Evidence {id: 'G0107'})
SET v.source = 'D014', v.offsetStart = 84, v.offsetEnd = 135, v.quote = 'Токарний верстат ЧПК-02 виконує операцію OPERATION.', v.method = 'gold-synthetic', v.model = 'n/a', v.confidence = 1.0, v.synthetic = true
MERGE (s)-[r:ASSERTS {predicate: 'виконує', evidence_id: 'G0107'}]->(o)
MERGE (v)-[:EVIDENCES_SUBJECT]->(s)
MERGE (v)-[:EVIDENCES_OBJECT]->(o);

MERGE (s:Entity {key: 'OPERATION:чистове точіння', type: 'OPERATION', name: 'чистове точіння'})
MERGE (o:Entity {key: 'TOOL:TOOL', type: 'TOOL', name: 'TOOL'})
MERGE (v:Evidence {id: 'G0108'})
SET v.source = 'D014', v.offsetStart = 136, v.offsetEnd = 190, v.quote = 'Операція чистове точіння використовує інструмент TOOL.', v.method = 'gold-synthetic', v.model = 'n/a', v.confidence = 1.0, v.synthetic = true
MERGE (s)-[r:ASSERTS {predicate: 'використовує', evidence_id: 'G0108'}]->(o)
MERGE (v)-[:EVIDENCES_SUBJECT]->(s)
MERGE (v)-[:EVIDENCES_OBJECT]->(o);

MERGE (s:Entity {key: 'EQUIPMENT:Токарний верстат ЧПК-02', type: 'EQUIPMENT', name: 'Токарний верстат ЧПК-02'})
MERGE (o:Entity {key: 'PARAMETER:PARAMETER', type: 'PARAMETER', name: 'PARAMETER'})
MERGE (v:Evidence {id: 'G0109'})
SET v.source = 'D014', v.offsetStart = 191, v.offsetEnd = 238, v.quote = 'Токарний верстат ЧПК-02 має параметр PARAMETER.', v.method = 'gold-synthetic', v.model = 'n/a', v.confidence = 1.0, v.synthetic = true
MERGE (s)-[r:ASSERTS {predicate: 'має_параметр', evidence_id: 'G0109'}]->(o)
MERGE (v)-[:EVIDENCES_SUBJECT]->(s)
MERGE (v)-[:EVIDENCES_OBJECT]->(o);

MERGE (s:Entity {key: 'PRODUCT:вал із сталі 45', type: 'PRODUCT', name: 'вал із сталі 45'})
MERGE (o:Entity {key: 'MATERIAL:MATERIAL', type: 'MATERIAL', name: 'MATERIAL'})
MERGE (v:Evidence {id: 'G0110'})
SET v.source = 'D014', v.offsetStart = 239, v.offsetEnd = 277, v.quote = 'вал із сталі 45 має матеріал MATERIAL.', v.method = 'gold-synthetic', v.model = 'n/a', v.confidence = 1.0, v.synthetic = true
MERGE (s)-[r:ASSERTS {predicate: 'має_матеріал', evidence_id: 'G0110'}]->(o)
MERGE (v)-[:EVIDENCES_SUBJECT]->(s)
MERGE (v)-[:EVIDENCES_OBJECT]->(o);

MERGE (s:Entity {key: 'TOOL:свердло Ø10', type: 'TOOL', name: 'свердло Ø10'})
MERGE (o:Entity {key: 'OPERATION:OPERATION', type: 'OPERATION', name: 'OPERATION'})
MERGE (v:Evidence {id: 'G0111'})
SET v.source = 'D014', v.offsetStart = 278, v.offsetEnd = 339, v.quote = 'Інструмент свердло Ø10 застосовується для операції OPERATION.', v.method = 'gold-synthetic', v.model = 'n/a', v.confidence = 1.0, v.synthetic = true
MERGE (s)-[r:ASSERTS {predicate: 'застосовується_для', evidence_id: 'G0111'}]->(o)
MERGE (v)-[:EVIDENCES_SUBJECT]->(s)
MERGE (v)-[:EVIDENCES_OBJECT]->(o);

MERGE (s:Entity {key: 'WORKSHOP:Механічний цех', type: 'WORKSHOP', name: 'Механічний цех'})
MERGE (o:Entity {key: 'EQUIPMENT:EQUIPMENT', type: 'EQUIPMENT', name: 'EQUIPMENT'})
MERGE (v:Evidence {id: 'G0112'})
SET v.source = 'D014', v.offsetStart = 340, v.offsetEnd = 384, v.quote = 'Механічний цех містить обладнання EQUIPMENT.', v.method = 'gold-synthetic', v.model = 'n/a', v.confidence = 1.0, v.synthetic = true
MERGE (s)-[r:ASSERTS {predicate: 'містить', evidence_id: 'G0112'}]->(o)
MERGE (v)-[:EVIDENCES_SUBJECT]->(s)
MERGE (v)-[:EVIDENCES_OBJECT]->(o);

MERGE (s:Entity {key: 'EQUIPMENT:Токарний верстат ЧПК-03', type: 'EQUIPMENT', name: 'Токарний верстат ЧПК-03'})
MERGE (o:Entity {key: 'PRODUCT:PRODUCT', type: 'PRODUCT', name: 'PRODUCT'})
MERGE (v:Evidence {id: 'G0113'})
SET v.source = 'D015', v.offsetStart = 0, v.offsetEnd = 41, v.quote = 'Токарний верстат ЧПК-03 обробляє PRODUCT.', v.method = 'gold-synthetic', v.model = 'n/a', v.confidence = 1.0, v.synthetic = true
MERGE (s)-[r:ASSERTS {predicate: 'обробляє', evidence_id: 'G0113'}]->(o)
MERGE (v)-[:EVIDENCES_SUBJECT]->(s)
MERGE (v)-[:EVIDENCES_OBJECT]->(o);

MERGE (s:Entity {key: 'BATCH:Партія ВАЛ-114', type: 'BATCH', name: 'Партія ВАЛ-114'})
MERGE (o:Entity {key: 'MATERIAL:MATERIAL', type: 'MATERIAL', name: 'MATERIAL'})
MERGE (v:Evidence {id: 'G0114'})
SET v.source = 'D015', v.offsetStart = 42, v.offsetEnd = 83, v.quote = 'Партія ВАЛ-114 виготовляється з MATERIAL.', v.method = 'gold-synthetic', v.model = 'n/a', v.confidence = 1.0, v.synthetic = true
MERGE (s)-[r:ASSERTS {predicate: 'виготовляється_з', evidence_id: 'G0114'}]->(o)
MERGE (v)-[:EVIDENCES_SUBJECT]->(s)
MERGE (v)-[:EVIDENCES_OBJECT]->(o);

MERGE (s:Entity {key: 'EQUIPMENT:Токарний верстат ЧПК-03', type: 'EQUIPMENT', name: 'Токарний верстат ЧПК-03'})
MERGE (o:Entity {key: 'OPERATION:OPERATION', type: 'OPERATION', name: 'OPERATION'})
MERGE (v:Evidence {id: 'G0115'})
SET v.source = 'D015', v.offsetStart = 84, v.offsetEnd = 135, v.quote = 'Токарний верстат ЧПК-03 виконує операцію OPERATION.', v.method = 'gold-synthetic', v.model = 'n/a', v.confidence = 1.0, v.synthetic = true
MERGE (s)-[r:ASSERTS {predicate: 'виконує', evidence_id: 'G0115'}]->(o)
MERGE (v)-[:EVIDENCES_SUBJECT]->(s)
MERGE (v)-[:EVIDENCES_OBJECT]->(o);

MERGE (s:Entity {key: 'OPERATION:свердління', type: 'OPERATION', name: 'свердління'})
MERGE (o:Entity {key: 'TOOL:TOOL', type: 'TOOL', name: 'TOOL'})
MERGE (v:Evidence {id: 'G0116'})
SET v.source = 'D015', v.offsetStart = 136, v.offsetEnd = 185, v.quote = 'Операція свердління використовує інструмент TOOL.', v.method = 'gold-synthetic', v.model = 'n/a', v.confidence = 1.0, v.synthetic = true
MERGE (s)-[r:ASSERTS {predicate: 'використовує', evidence_id: 'G0116'}]->(o)
MERGE (v)-[:EVIDENCES_SUBJECT]->(s)
MERGE (v)-[:EVIDENCES_OBJECT]->(o);

MERGE (s:Entity {key: 'EQUIPMENT:Токарний верстат ЧПК-03', type: 'EQUIPMENT', name: 'Токарний верстат ЧПК-03'})
MERGE (o:Entity {key: 'PARAMETER:PARAMETER', type: 'PARAMETER', name: 'PARAMETER'})
MERGE (v:Evidence {id: 'G0117'})
SET v.source = 'D015', v.offsetStart = 186, v.offsetEnd = 233, v.quote = 'Токарний верстат ЧПК-03 має параметр PARAMETER.', v.method = 'gold-synthetic', v.model = 'n/a', v.confidence = 1.0, v.synthetic = true
MERGE (s)-[r:ASSERTS {predicate: 'має_параметр', evidence_id: 'G0117'}]->(o)
MERGE (v)-[:EVIDENCES_SUBJECT]->(s)
MERGE (v)-[:EVIDENCES_OBJECT]->(o);

MERGE (s:Entity {key: 'PRODUCT:вал із сталі 45', type: 'PRODUCT', name: 'вал із сталі 45'})
MERGE (o:Entity {key: 'MATERIAL:MATERIAL', type: 'MATERIAL', name: 'MATERIAL'})
MERGE (v:Evidence {id: 'G0118'})
SET v.source = 'D015', v.offsetStart = 234, v.offsetEnd = 272, v.quote = 'вал із сталі 45 має матеріал MATERIAL.', v.method = 'gold-synthetic', v.model = 'n/a', v.confidence = 1.0, v.synthetic = true
MERGE (s)-[r:ASSERTS {predicate: 'має_матеріал', evidence_id: 'G0118'}]->(o)
MERGE (v)-[:EVIDENCES_SUBJECT]->(s)
MERGE (v)-[:EVIDENCES_OBJECT]->(o);

MERGE (s:Entity {key: 'TOOL:штангенциркуль', type: 'TOOL', name: 'штангенциркуль'})
MERGE (o:Entity {key: 'OPERATION:OPERATION', type: 'OPERATION', name: 'OPERATION'})
MERGE (v:Evidence {id: 'G0119'})
SET v.source = 'D015', v.offsetStart = 273, v.offsetEnd = 337, v.quote = 'Інструмент штангенциркуль застосовується для операції OPERATION.', v.method = 'gold-synthetic', v.model = 'n/a', v.confidence = 1.0, v.synthetic = true
MERGE (s)-[r:ASSERTS {predicate: 'застосовується_для', evidence_id: 'G0119'}]->(o)
MERGE (v)-[:EVIDENCES_SUBJECT]->(s)
MERGE (v)-[:EVIDENCES_OBJECT]->(o);

MERGE (s:Entity {key: 'WORKSHOP:Механічний цех', type: 'WORKSHOP', name: 'Механічний цех'})
MERGE (o:Entity {key: 'EQUIPMENT:EQUIPMENT', type: 'EQUIPMENT', name: 'EQUIPMENT'})
MERGE (v:Evidence {id: 'G0120'})
SET v.source = 'D015', v.offsetStart = 338, v.offsetEnd = 382, v.quote = 'Механічний цех містить обладнання EQUIPMENT.', v.method = 'gold-synthetic', v.model = 'n/a', v.confidence = 1.0, v.synthetic = true
MERGE (s)-[r:ASSERTS {predicate: 'містить', evidence_id: 'G0120'}]->(o)
MERGE (v)-[:EVIDENCES_SUBJECT]->(s)
MERGE (v)-[:EVIDENCES_OBJECT]->(o);

MERGE (s:Entity {key: 'EQUIPMENT:Токарний верстат ЧПК-04', type: 'EQUIPMENT', name: 'Токарний верстат ЧПК-04'})
MERGE (o:Entity {key: 'PRODUCT:PRODUCT', type: 'PRODUCT', name: 'PRODUCT'})
MERGE (v:Evidence {id: 'G0121'})
SET v.source = 'D016', v.offsetStart = 0, v.offsetEnd = 41, v.quote = 'Токарний верстат ЧПК-04 обробляє PRODUCT.', v.method = 'gold-synthetic', v.model = 'n/a', v.confidence = 1.0, v.synthetic = true
MERGE (s)-[r:ASSERTS {predicate: 'обробляє', evidence_id: 'G0121'}]->(o)
MERGE (v)-[:EVIDENCES_SUBJECT]->(s)
MERGE (v)-[:EVIDENCES_OBJECT]->(o);

MERGE (s:Entity {key: 'BATCH:Партія ВАЛ-115', type: 'BATCH', name: 'Партія ВАЛ-115'})
MERGE (o:Entity {key: 'MATERIAL:MATERIAL', type: 'MATERIAL', name: 'MATERIAL'})
MERGE (v:Evidence {id: 'G0122'})
SET v.source = 'D016', v.offsetStart = 42, v.offsetEnd = 83, v.quote = 'Партія ВАЛ-115 виготовляється з MATERIAL.', v.method = 'gold-synthetic', v.model = 'n/a', v.confidence = 1.0, v.synthetic = true
MERGE (s)-[r:ASSERTS {predicate: 'виготовляється_з', evidence_id: 'G0122'}]->(o)
MERGE (v)-[:EVIDENCES_SUBJECT]->(s)
MERGE (v)-[:EVIDENCES_OBJECT]->(o);

MERGE (s:Entity {key: 'EQUIPMENT:Токарний верстат ЧПК-04', type: 'EQUIPMENT', name: 'Токарний верстат ЧПК-04'})
MERGE (o:Entity {key: 'OPERATION:OPERATION', type: 'OPERATION', name: 'OPERATION'})
MERGE (v:Evidence {id: 'G0123'})
SET v.source = 'D016', v.offsetStart = 84, v.offsetEnd = 135, v.quote = 'Токарний верстат ЧПК-04 виконує операцію OPERATION.', v.method = 'gold-synthetic', v.model = 'n/a', v.confidence = 1.0, v.synthetic = true
MERGE (s)-[r:ASSERTS {predicate: 'виконує', evidence_id: 'G0123'}]->(o)
MERGE (v)-[:EVIDENCES_SUBJECT]->(s)
MERGE (v)-[:EVIDENCES_OBJECT]->(o);

MERGE (s:Entity {key: 'OPERATION:контроль розміру', type: 'OPERATION', name: 'контроль розміру'})
MERGE (o:Entity {key: 'TOOL:TOOL', type: 'TOOL', name: 'TOOL'})
MERGE (v:Evidence {id: 'G0124'})
SET v.source = 'D016', v.offsetStart = 136, v.offsetEnd = 191, v.quote = 'Операція контроль розміру використовує інструмент TOOL.', v.method = 'gold-synthetic', v.model = 'n/a', v.confidence = 1.0, v.synthetic = true
MERGE (s)-[r:ASSERTS {predicate: 'використовує', evidence_id: 'G0124'}]->(o)
MERGE (v)-[:EVIDENCES_SUBJECT]->(s)
MERGE (v)-[:EVIDENCES_OBJECT]->(o);

MERGE (s:Entity {key: 'EQUIPMENT:Токарний верстат ЧПК-04', type: 'EQUIPMENT', name: 'Токарний верстат ЧПК-04'})
MERGE (o:Entity {key: 'PARAMETER:PARAMETER', type: 'PARAMETER', name: 'PARAMETER'})
MERGE (v:Evidence {id: 'G0125'})
SET v.source = 'D016', v.offsetStart = 192, v.offsetEnd = 239, v.quote = 'Токарний верстат ЧПК-04 має параметр PARAMETER.', v.method = 'gold-synthetic', v.model = 'n/a', v.confidence = 1.0, v.synthetic = true
MERGE (s)-[r:ASSERTS {predicate: 'має_параметр', evidence_id: 'G0125'}]->(o)
MERGE (v)-[:EVIDENCES_SUBJECT]->(s)
MERGE (v)-[:EVIDENCES_OBJECT]->(o);

MERGE (s:Entity {key: 'PRODUCT:вал із сталі 45', type: 'PRODUCT', name: 'вал із сталі 45'})
MERGE (o:Entity {key: 'MATERIAL:MATERIAL', type: 'MATERIAL', name: 'MATERIAL'})
MERGE (v:Evidence {id: 'G0126'})
SET v.source = 'D016', v.offsetStart = 240, v.offsetEnd = 278, v.quote = 'вал із сталі 45 має матеріал MATERIAL.', v.method = 'gold-synthetic', v.model = 'n/a', v.confidence = 1.0, v.synthetic = true
MERGE (s)-[r:ASSERTS {predicate: 'має_матеріал', evidence_id: 'G0126'}]->(o)
MERGE (v)-[:EVIDENCES_SUBJECT]->(s)
MERGE (v)-[:EVIDENCES_OBJECT]->(o);

MERGE (s:Entity {key: 'TOOL:мікрометр', type: 'TOOL', name: 'мікрометр'})
MERGE (o:Entity {key: 'OPERATION:OPERATION', type: 'OPERATION', name: 'OPERATION'})
MERGE (v:Evidence {id: 'G0127'})
SET v.source = 'D016', v.offsetStart = 279, v.offsetEnd = 338, v.quote = 'Інструмент мікрометр застосовується для операції OPERATION.', v.method = 'gold-synthetic', v.model = 'n/a', v.confidence = 1.0, v.synthetic = true
MERGE (s)-[r:ASSERTS {predicate: 'застосовується_для', evidence_id: 'G0127'}]->(o)
MERGE (v)-[:EVIDENCES_SUBJECT]->(s)
MERGE (v)-[:EVIDENCES_OBJECT]->(o);

MERGE (s:Entity {key: 'WORKSHOP:Механічний цех', type: 'WORKSHOP', name: 'Механічний цех'})
MERGE (o:Entity {key: 'EQUIPMENT:EQUIPMENT', type: 'EQUIPMENT', name: 'EQUIPMENT'})
MERGE (v:Evidence {id: 'G0128'})
SET v.source = 'D016', v.offsetStart = 339, v.offsetEnd = 383, v.quote = 'Механічний цех містить обладнання EQUIPMENT.', v.method = 'gold-synthetic', v.model = 'n/a', v.confidence = 1.0, v.synthetic = true
MERGE (s)-[r:ASSERTS {predicate: 'містить', evidence_id: 'G0128'}]->(o)
MERGE (v)-[:EVIDENCES_SUBJECT]->(s)
MERGE (v)-[:EVIDENCES_OBJECT]->(o);

MERGE (s:Entity {key: 'EQUIPMENT:Токарний верстат ЧПК-01', type: 'EQUIPMENT', name: 'Токарний верстат ЧПК-01'})
MERGE (o:Entity {key: 'PRODUCT:PRODUCT', type: 'PRODUCT', name: 'PRODUCT'})
MERGE (v:Evidence {id: 'G0129'})
SET v.source = 'D017', v.offsetStart = 0, v.offsetEnd = 41, v.quote = 'Токарний верстат ЧПК-01 обробляє PRODUCT.', v.method = 'gold-synthetic', v.model = 'n/a', v.confidence = 1.0, v.synthetic = true
MERGE (s)-[r:ASSERTS {predicate: 'обробляє', evidence_id: 'G0129'}]->(o)
MERGE (v)-[:EVIDENCES_SUBJECT]->(s)
MERGE (v)-[:EVIDENCES_OBJECT]->(o);

MERGE (s:Entity {key: 'BATCH:Партія ВАЛ-116', type: 'BATCH', name: 'Партія ВАЛ-116'})
MERGE (o:Entity {key: 'MATERIAL:MATERIAL', type: 'MATERIAL', name: 'MATERIAL'})
MERGE (v:Evidence {id: 'G0130'})
SET v.source = 'D017', v.offsetStart = 42, v.offsetEnd = 83, v.quote = 'Партія ВАЛ-116 виготовляється з MATERIAL.', v.method = 'gold-synthetic', v.model = 'n/a', v.confidence = 1.0, v.synthetic = true
MERGE (s)-[r:ASSERTS {predicate: 'виготовляється_з', evidence_id: 'G0130'}]->(o)
MERGE (v)-[:EVIDENCES_SUBJECT]->(s)
MERGE (v)-[:EVIDENCES_OBJECT]->(o);

MERGE (s:Entity {key: 'EQUIPMENT:Токарний верстат ЧПК-01', type: 'EQUIPMENT', name: 'Токарний верстат ЧПК-01'})
MERGE (o:Entity {key: 'OPERATION:OPERATION', type: 'OPERATION', name: 'OPERATION'})
MERGE (v:Evidence {id: 'G0131'})
SET v.source = 'D017', v.offsetStart = 84, v.offsetEnd = 135, v.quote = 'Токарний верстат ЧПК-01 виконує операцію OPERATION.', v.method = 'gold-synthetic', v.model = 'n/a', v.confidence = 1.0, v.synthetic = true
MERGE (s)-[r:ASSERTS {predicate: 'виконує', evidence_id: 'G0131'}]->(o)
MERGE (v)-[:EVIDENCES_SUBJECT]->(s)
MERGE (v)-[:EVIDENCES_OBJECT]->(o);

MERGE (s:Entity {key: 'OPERATION:чорнове точіння', type: 'OPERATION', name: 'чорнове точіння'})
MERGE (o:Entity {key: 'TOOL:TOOL', type: 'TOOL', name: 'TOOL'})
MERGE (v:Evidence {id: 'G0132'})
SET v.source = 'D017', v.offsetStart = 136, v.offsetEnd = 190, v.quote = 'Операція чорнове точіння використовує інструмент TOOL.', v.method = 'gold-synthetic', v.model = 'n/a', v.confidence = 1.0, v.synthetic = true
MERGE (s)-[r:ASSERTS {predicate: 'використовує', evidence_id: 'G0132'}]->(o)
MERGE (v)-[:EVIDENCES_SUBJECT]->(s)
MERGE (v)-[:EVIDENCES_OBJECT]->(o);

MERGE (s:Entity {key: 'EQUIPMENT:Токарний верстат ЧПК-01', type: 'EQUIPMENT', name: 'Токарний верстат ЧПК-01'})
MERGE (o:Entity {key: 'PARAMETER:PARAMETER', type: 'PARAMETER', name: 'PARAMETER'})
MERGE (v:Evidence {id: 'G0133'})
SET v.source = 'D017', v.offsetStart = 191, v.offsetEnd = 238, v.quote = 'Токарний верстат ЧПК-01 має параметр PARAMETER.', v.method = 'gold-synthetic', v.model = 'n/a', v.confidence = 1.0, v.synthetic = true
MERGE (s)-[r:ASSERTS {predicate: 'має_параметр', evidence_id: 'G0133'}]->(o)
MERGE (v)-[:EVIDENCES_SUBJECT]->(s)
MERGE (v)-[:EVIDENCES_OBJECT]->(o);

MERGE (s:Entity {key: 'PRODUCT:вал із сталі 45', type: 'PRODUCT', name: 'вал із сталі 45'})
MERGE (o:Entity {key: 'MATERIAL:MATERIAL', type: 'MATERIAL', name: 'MATERIAL'})
MERGE (v:Evidence {id: 'G0134'})
SET v.source = 'D017', v.offsetStart = 239, v.offsetEnd = 277, v.quote = 'вал із сталі 45 має матеріал MATERIAL.', v.method = 'gold-synthetic', v.model = 'n/a', v.confidence = 1.0, v.synthetic = true
MERGE (s)-[r:ASSERTS {predicate: 'має_матеріал', evidence_id: 'G0134'}]->(o)
MERGE (v)-[:EVIDENCES_SUBJECT]->(s)
MERGE (v)-[:EVIDENCES_OBJECT]->(o);

MERGE (s:Entity {key: 'TOOL:різець CNMG', type: 'TOOL', name: 'різець CNMG'})
MERGE (o:Entity {key: 'OPERATION:OPERATION', type: 'OPERATION', name: 'OPERATION'})
MERGE (v:Evidence {id: 'G0135'})
SET v.source = 'D017', v.offsetStart = 278, v.offsetEnd = 339, v.quote = 'Інструмент різець CNMG застосовується для операції OPERATION.', v.method = 'gold-synthetic', v.model = 'n/a', v.confidence = 1.0, v.synthetic = true
MERGE (s)-[r:ASSERTS {predicate: 'застосовується_для', evidence_id: 'G0135'}]->(o)
MERGE (v)-[:EVIDENCES_SUBJECT]->(s)
MERGE (v)-[:EVIDENCES_OBJECT]->(o);

MERGE (s:Entity {key: 'WORKSHOP:Механічний цех', type: 'WORKSHOP', name: 'Механічний цех'})
MERGE (o:Entity {key: 'EQUIPMENT:EQUIPMENT', type: 'EQUIPMENT', name: 'EQUIPMENT'})
MERGE (v:Evidence {id: 'G0136'})
SET v.source = 'D017', v.offsetStart = 340, v.offsetEnd = 384, v.quote = 'Механічний цех містить обладнання EQUIPMENT.', v.method = 'gold-synthetic', v.model = 'n/a', v.confidence = 1.0, v.synthetic = true
MERGE (s)-[r:ASSERTS {predicate: 'містить', evidence_id: 'G0136'}]->(o)
MERGE (v)-[:EVIDENCES_SUBJECT]->(s)
MERGE (v)-[:EVIDENCES_OBJECT]->(o);

MERGE (s:Entity {key: 'EQUIPMENT:Токарний верстат ЧПК-02', type: 'EQUIPMENT', name: 'Токарний верстат ЧПК-02'})
MERGE (o:Entity {key: 'PRODUCT:PRODUCT', type: 'PRODUCT', name: 'PRODUCT'})
MERGE (v:Evidence {id: 'G0137'})
SET v.source = 'D018', v.offsetStart = 0, v.offsetEnd = 41, v.quote = 'Токарний верстат ЧПК-02 обробляє PRODUCT.', v.method = 'gold-synthetic', v.model = 'n/a', v.confidence = 1.0, v.synthetic = true
MERGE (s)-[r:ASSERTS {predicate: 'обробляє', evidence_id: 'G0137'}]->(o)
MERGE (v)-[:EVIDENCES_SUBJECT]->(s)
MERGE (v)-[:EVIDENCES_OBJECT]->(o);

MERGE (s:Entity {key: 'BATCH:Партія ВАЛ-117', type: 'BATCH', name: 'Партія ВАЛ-117'})
MERGE (o:Entity {key: 'MATERIAL:MATERIAL', type: 'MATERIAL', name: 'MATERIAL'})
MERGE (v:Evidence {id: 'G0138'})
SET v.source = 'D018', v.offsetStart = 42, v.offsetEnd = 83, v.quote = 'Партія ВАЛ-117 виготовляється з MATERIAL.', v.method = 'gold-synthetic', v.model = 'n/a', v.confidence = 1.0, v.synthetic = true
MERGE (s)-[r:ASSERTS {predicate: 'виготовляється_з', evidence_id: 'G0138'}]->(o)
MERGE (v)-[:EVIDENCES_SUBJECT]->(s)
MERGE (v)-[:EVIDENCES_OBJECT]->(o);

MERGE (s:Entity {key: 'EQUIPMENT:Токарний верстат ЧПК-02', type: 'EQUIPMENT', name: 'Токарний верстат ЧПК-02'})
MERGE (o:Entity {key: 'OPERATION:OPERATION', type: 'OPERATION', name: 'OPERATION'})
MERGE (v:Evidence {id: 'G0139'})
SET v.source = 'D018', v.offsetStart = 84, v.offsetEnd = 135, v.quote = 'Токарний верстат ЧПК-02 виконує операцію OPERATION.', v.method = 'gold-synthetic', v.model = 'n/a', v.confidence = 1.0, v.synthetic = true
MERGE (s)-[r:ASSERTS {predicate: 'виконує', evidence_id: 'G0139'}]->(o)
MERGE (v)-[:EVIDENCES_SUBJECT]->(s)
MERGE (v)-[:EVIDENCES_OBJECT]->(o);

MERGE (s:Entity {key: 'OPERATION:чистове точіння', type: 'OPERATION', name: 'чистове точіння'})
MERGE (o:Entity {key: 'TOOL:TOOL', type: 'TOOL', name: 'TOOL'})
MERGE (v:Evidence {id: 'G0140'})
SET v.source = 'D018', v.offsetStart = 136, v.offsetEnd = 190, v.quote = 'Операція чистове точіння використовує інструмент TOOL.', v.method = 'gold-synthetic', v.model = 'n/a', v.confidence = 1.0, v.synthetic = true
MERGE (s)-[r:ASSERTS {predicate: 'використовує', evidence_id: 'G0140'}]->(o)
MERGE (v)-[:EVIDENCES_SUBJECT]->(s)
MERGE (v)-[:EVIDENCES_OBJECT]->(o);

MERGE (s:Entity {key: 'EQUIPMENT:Токарний верстат ЧПК-02', type: 'EQUIPMENT', name: 'Токарний верстат ЧПК-02'})
MERGE (o:Entity {key: 'PARAMETER:PARAMETER', type: 'PARAMETER', name: 'PARAMETER'})
MERGE (v:Evidence {id: 'G0141'})
SET v.source = 'D018', v.offsetStart = 191, v.offsetEnd = 238, v.quote = 'Токарний верстат ЧПК-02 має параметр PARAMETER.', v.method = 'gold-synthetic', v.model = 'n/a', v.confidence = 1.0, v.synthetic = true
MERGE (s)-[r:ASSERTS {predicate: 'має_параметр', evidence_id: 'G0141'}]->(o)
MERGE (v)-[:EVIDENCES_SUBJECT]->(s)
MERGE (v)-[:EVIDENCES_OBJECT]->(o);

MERGE (s:Entity {key: 'PRODUCT:вал із сталі 45', type: 'PRODUCT', name: 'вал із сталі 45'})
MERGE (o:Entity {key: 'MATERIAL:MATERIAL', type: 'MATERIAL', name: 'MATERIAL'})
MERGE (v:Evidence {id: 'G0142'})
SET v.source = 'D018', v.offsetStart = 239, v.offsetEnd = 277, v.quote = 'вал із сталі 45 має матеріал MATERIAL.', v.method = 'gold-synthetic', v.model = 'n/a', v.confidence = 1.0, v.synthetic = true
MERGE (s)-[r:ASSERTS {predicate: 'має_матеріал', evidence_id: 'G0142'}]->(o)
MERGE (v)-[:EVIDENCES_SUBJECT]->(s)
MERGE (v)-[:EVIDENCES_OBJECT]->(o);

MERGE (s:Entity {key: 'TOOL:свердло Ø10', type: 'TOOL', name: 'свердло Ø10'})
MERGE (o:Entity {key: 'OPERATION:OPERATION', type: 'OPERATION', name: 'OPERATION'})
MERGE (v:Evidence {id: 'G0143'})
SET v.source = 'D018', v.offsetStart = 278, v.offsetEnd = 339, v.quote = 'Інструмент свердло Ø10 застосовується для операції OPERATION.', v.method = 'gold-synthetic', v.model = 'n/a', v.confidence = 1.0, v.synthetic = true
MERGE (s)-[r:ASSERTS {predicate: 'застосовується_для', evidence_id: 'G0143'}]->(o)
MERGE (v)-[:EVIDENCES_SUBJECT]->(s)
MERGE (v)-[:EVIDENCES_OBJECT]->(o);

MERGE (s:Entity {key: 'WORKSHOP:Механічний цех', type: 'WORKSHOP', name: 'Механічний цех'})
MERGE (o:Entity {key: 'EQUIPMENT:EQUIPMENT', type: 'EQUIPMENT', name: 'EQUIPMENT'})
MERGE (v:Evidence {id: 'G0144'})
SET v.source = 'D018', v.offsetStart = 340, v.offsetEnd = 384, v.quote = 'Механічний цех містить обладнання EQUIPMENT.', v.method = 'gold-synthetic', v.model = 'n/a', v.confidence = 1.0, v.synthetic = true
MERGE (s)-[r:ASSERTS {predicate: 'містить', evidence_id: 'G0144'}]->(o)
MERGE (v)-[:EVIDENCES_SUBJECT]->(s)
MERGE (v)-[:EVIDENCES_OBJECT]->(o);

MERGE (s:Entity {key: 'EQUIPMENT:Токарний верстат ЧПК-03', type: 'EQUIPMENT', name: 'Токарний верстат ЧПК-03'})
MERGE (o:Entity {key: 'PRODUCT:PRODUCT', type: 'PRODUCT', name: 'PRODUCT'})
MERGE (v:Evidence {id: 'G0145'})
SET v.source = 'D019', v.offsetStart = 0, v.offsetEnd = 41, v.quote = 'Токарний верстат ЧПК-03 обробляє PRODUCT.', v.method = 'gold-synthetic', v.model = 'n/a', v.confidence = 1.0, v.synthetic = true
MERGE (s)-[r:ASSERTS {predicate: 'обробляє', evidence_id: 'G0145'}]->(o)
MERGE (v)-[:EVIDENCES_SUBJECT]->(s)
MERGE (v)-[:EVIDENCES_OBJECT]->(o);

MERGE (s:Entity {key: 'BATCH:Партія ВАЛ-118', type: 'BATCH', name: 'Партія ВАЛ-118'})
MERGE (o:Entity {key: 'MATERIAL:MATERIAL', type: 'MATERIAL', name: 'MATERIAL'})
MERGE (v:Evidence {id: 'G0146'})
SET v.source = 'D019', v.offsetStart = 42, v.offsetEnd = 83, v.quote = 'Партія ВАЛ-118 виготовляється з MATERIAL.', v.method = 'gold-synthetic', v.model = 'n/a', v.confidence = 1.0, v.synthetic = true
MERGE (s)-[r:ASSERTS {predicate: 'виготовляється_з', evidence_id: 'G0146'}]->(o)
MERGE (v)-[:EVIDENCES_SUBJECT]->(s)
MERGE (v)-[:EVIDENCES_OBJECT]->(o);

MERGE (s:Entity {key: 'EQUIPMENT:Токарний верстат ЧПК-03', type: 'EQUIPMENT', name: 'Токарний верстат ЧПК-03'})
MERGE (o:Entity {key: 'OPERATION:OPERATION', type: 'OPERATION', name: 'OPERATION'})
MERGE (v:Evidence {id: 'G0147'})
SET v.source = 'D019', v.offsetStart = 84, v.offsetEnd = 135, v.quote = 'Токарний верстат ЧПК-03 виконує операцію OPERATION.', v.method = 'gold-synthetic', v.model = 'n/a', v.confidence = 1.0, v.synthetic = true
MERGE (s)-[r:ASSERTS {predicate: 'виконує', evidence_id: 'G0147'}]->(o)
MERGE (v)-[:EVIDENCES_SUBJECT]->(s)
MERGE (v)-[:EVIDENCES_OBJECT]->(o);

MERGE (s:Entity {key: 'OPERATION:свердління', type: 'OPERATION', name: 'свердління'})
MERGE (o:Entity {key: 'TOOL:TOOL', type: 'TOOL', name: 'TOOL'})
MERGE (v:Evidence {id: 'G0148'})
SET v.source = 'D019', v.offsetStart = 136, v.offsetEnd = 185, v.quote = 'Операція свердління використовує інструмент TOOL.', v.method = 'gold-synthetic', v.model = 'n/a', v.confidence = 1.0, v.synthetic = true
MERGE (s)-[r:ASSERTS {predicate: 'використовує', evidence_id: 'G0148'}]->(o)
MERGE (v)-[:EVIDENCES_SUBJECT]->(s)
MERGE (v)-[:EVIDENCES_OBJECT]->(o);

MERGE (s:Entity {key: 'EQUIPMENT:Токарний верстат ЧПК-03', type: 'EQUIPMENT', name: 'Токарний верстат ЧПК-03'})
MERGE (o:Entity {key: 'PARAMETER:PARAMETER', type: 'PARAMETER', name: 'PARAMETER'})
MERGE (v:Evidence {id: 'G0149'})
SET v.source = 'D019', v.offsetStart = 186, v.offsetEnd = 233, v.quote = 'Токарний верстат ЧПК-03 має параметр PARAMETER.', v.method = 'gold-synthetic', v.model = 'n/a', v.confidence = 1.0, v.synthetic = true
MERGE (s)-[r:ASSERTS {predicate: 'має_параметр', evidence_id: 'G0149'}]->(o)
MERGE (v)-[:EVIDENCES_SUBJECT]->(s)
MERGE (v)-[:EVIDENCES_OBJECT]->(o);

MERGE (s:Entity {key: 'PRODUCT:вал із сталі 45', type: 'PRODUCT', name: 'вал із сталі 45'})
MERGE (o:Entity {key: 'MATERIAL:MATERIAL', type: 'MATERIAL', name: 'MATERIAL'})
MERGE (v:Evidence {id: 'G0150'})
SET v.source = 'D019', v.offsetStart = 234, v.offsetEnd = 272, v.quote = 'вал із сталі 45 має матеріал MATERIAL.', v.method = 'gold-synthetic', v.model = 'n/a', v.confidence = 1.0, v.synthetic = true
MERGE (s)-[r:ASSERTS {predicate: 'має_матеріал', evidence_id: 'G0150'}]->(o)
MERGE (v)-[:EVIDENCES_SUBJECT]->(s)
MERGE (v)-[:EVIDENCES_OBJECT]->(o);

MERGE (s:Entity {key: 'TOOL:штангенциркуль', type: 'TOOL', name: 'штангенциркуль'})
MERGE (o:Entity {key: 'OPERATION:OPERATION', type: 'OPERATION', name: 'OPERATION'})
MERGE (v:Evidence {id: 'G0151'})
SET v.source = 'D019', v.offsetStart = 273, v.offsetEnd = 337, v.quote = 'Інструмент штангенциркуль застосовується для операції OPERATION.', v.method = 'gold-synthetic', v.model = 'n/a', v.confidence = 1.0, v.synthetic = true
MERGE (s)-[r:ASSERTS {predicate: 'застосовується_для', evidence_id: 'G0151'}]->(o)
MERGE (v)-[:EVIDENCES_SUBJECT]->(s)
MERGE (v)-[:EVIDENCES_OBJECT]->(o);

MERGE (s:Entity {key: 'WORKSHOP:Механічний цех', type: 'WORKSHOP', name: 'Механічний цех'})
MERGE (o:Entity {key: 'EQUIPMENT:EQUIPMENT', type: 'EQUIPMENT', name: 'EQUIPMENT'})
MERGE (v:Evidence {id: 'G0152'})
SET v.source = 'D019', v.offsetStart = 338, v.offsetEnd = 382, v.quote = 'Механічний цех містить обладнання EQUIPMENT.', v.method = 'gold-synthetic', v.model = 'n/a', v.confidence = 1.0, v.synthetic = true
MERGE (s)-[r:ASSERTS {predicate: 'містить', evidence_id: 'G0152'}]->(o)
MERGE (v)-[:EVIDENCES_SUBJECT]->(s)
MERGE (v)-[:EVIDENCES_OBJECT]->(o);

MERGE (s:Entity {key: 'EQUIPMENT:Токарний верстат ЧПК-04', type: 'EQUIPMENT', name: 'Токарний верстат ЧПК-04'})
MERGE (o:Entity {key: 'PRODUCT:PRODUCT', type: 'PRODUCT', name: 'PRODUCT'})
MERGE (v:Evidence {id: 'G0153'})
SET v.source = 'D020', v.offsetStart = 0, v.offsetEnd = 41, v.quote = 'Токарний верстат ЧПК-04 обробляє PRODUCT.', v.method = 'gold-synthetic', v.model = 'n/a', v.confidence = 1.0, v.synthetic = true
MERGE (s)-[r:ASSERTS {predicate: 'обробляє', evidence_id: 'G0153'}]->(o)
MERGE (v)-[:EVIDENCES_SUBJECT]->(s)
MERGE (v)-[:EVIDENCES_OBJECT]->(o);

MERGE (s:Entity {key: 'BATCH:Партія ВАЛ-119', type: 'BATCH', name: 'Партія ВАЛ-119'})
MERGE (o:Entity {key: 'MATERIAL:MATERIAL', type: 'MATERIAL', name: 'MATERIAL'})
MERGE (v:Evidence {id: 'G0154'})
SET v.source = 'D020', v.offsetStart = 42, v.offsetEnd = 83, v.quote = 'Партія ВАЛ-119 виготовляється з MATERIAL.', v.method = 'gold-synthetic', v.model = 'n/a', v.confidence = 1.0, v.synthetic = true
MERGE (s)-[r:ASSERTS {predicate: 'виготовляється_з', evidence_id: 'G0154'}]->(o)
MERGE (v)-[:EVIDENCES_SUBJECT]->(s)
MERGE (v)-[:EVIDENCES_OBJECT]->(o);

MERGE (s:Entity {key: 'EQUIPMENT:Токарний верстат ЧПК-04', type: 'EQUIPMENT', name: 'Токарний верстат ЧПК-04'})
MERGE (o:Entity {key: 'OPERATION:OPERATION', type: 'OPERATION', name: 'OPERATION'})
MERGE (v:Evidence {id: 'G0155'})
SET v.source = 'D020', v.offsetStart = 84, v.offsetEnd = 135, v.quote = 'Токарний верстат ЧПК-04 виконує операцію OPERATION.', v.method = 'gold-synthetic', v.model = 'n/a', v.confidence = 1.0, v.synthetic = true
MERGE (s)-[r:ASSERTS {predicate: 'виконує', evidence_id: 'G0155'}]->(o)
MERGE (v)-[:EVIDENCES_SUBJECT]->(s)
MERGE (v)-[:EVIDENCES_OBJECT]->(o);

MERGE (s:Entity {key: 'OPERATION:контроль розміру', type: 'OPERATION', name: 'контроль розміру'})
MERGE (o:Entity {key: 'TOOL:TOOL', type: 'TOOL', name: 'TOOL'})
MERGE (v:Evidence {id: 'G0156'})
SET v.source = 'D020', v.offsetStart = 136, v.offsetEnd = 191, v.quote = 'Операція контроль розміру використовує інструмент TOOL.', v.method = 'gold-synthetic', v.model = 'n/a', v.confidence = 1.0, v.synthetic = true
MERGE (s)-[r:ASSERTS {predicate: 'використовує', evidence_id: 'G0156'}]->(o)
MERGE (v)-[:EVIDENCES_SUBJECT]->(s)
MERGE (v)-[:EVIDENCES_OBJECT]->(o);

MERGE (s:Entity {key: 'EQUIPMENT:Токарний верстат ЧПК-04', type: 'EQUIPMENT', name: 'Токарний верстат ЧПК-04'})
MERGE (o:Entity {key: 'PARAMETER:PARAMETER', type: 'PARAMETER', name: 'PARAMETER'})
MERGE (v:Evidence {id: 'G0157'})
SET v.source = 'D020', v.offsetStart = 192, v.offsetEnd = 239, v.quote = 'Токарний верстат ЧПК-04 має параметр PARAMETER.', v.method = 'gold-synthetic', v.model = 'n/a', v.confidence = 1.0, v.synthetic = true
MERGE (s)-[r:ASSERTS {predicate: 'має_параметр', evidence_id: 'G0157'}]->(o)
MERGE (v)-[:EVIDENCES_SUBJECT]->(s)
MERGE (v)-[:EVIDENCES_OBJECT]->(o);

MERGE (s:Entity {key: 'PRODUCT:вал із сталі 45', type: 'PRODUCT', name: 'вал із сталі 45'})
MERGE (o:Entity {key: 'MATERIAL:MATERIAL', type: 'MATERIAL', name: 'MATERIAL'})
MERGE (v:Evidence {id: 'G0158'})
SET v.source = 'D020', v.offsetStart = 240, v.offsetEnd = 278, v.quote = 'вал із сталі 45 має матеріал MATERIAL.', v.method = 'gold-synthetic', v.model = 'n/a', v.confidence = 1.0, v.synthetic = true
MERGE (s)-[r:ASSERTS {predicate: 'має_матеріал', evidence_id: 'G0158'}]->(o)
MERGE (v)-[:EVIDENCES_SUBJECT]->(s)
MERGE (v)-[:EVIDENCES_OBJECT]->(o);

MERGE (s:Entity {key: 'TOOL:мікрометр', type: 'TOOL', name: 'мікрометр'})
MERGE (o:Entity {key: 'OPERATION:OPERATION', type: 'OPERATION', name: 'OPERATION'})
MERGE (v:Evidence {id: 'G0159'})
SET v.source = 'D020', v.offsetStart = 279, v.offsetEnd = 338, v.quote = 'Інструмент мікрометр застосовується для операції OPERATION.', v.method = 'gold-synthetic', v.model = 'n/a', v.confidence = 1.0, v.synthetic = true
MERGE (s)-[r:ASSERTS {predicate: 'застосовується_для', evidence_id: 'G0159'}]->(o)
MERGE (v)-[:EVIDENCES_SUBJECT]->(s)
MERGE (v)-[:EVIDENCES_OBJECT]->(o);

MERGE (s:Entity {key: 'WORKSHOP:Механічний цех', type: 'WORKSHOP', name: 'Механічний цех'})
MERGE (o:Entity {key: 'EQUIPMENT:EQUIPMENT', type: 'EQUIPMENT', name: 'EQUIPMENT'})
MERGE (v:Evidence {id: 'G0160'})
SET v.source = 'D020', v.offsetStart = 339, v.offsetEnd = 383, v.quote = 'Механічний цех містить обладнання EQUIPMENT.', v.method = 'gold-synthetic', v.model = 'n/a', v.confidence = 1.0, v.synthetic = true
MERGE (s)-[r:ASSERTS {predicate: 'містить', evidence_id: 'G0160'}]->(o)
MERGE (v)-[:EVIDENCES_SUBJECT]->(s)
MERGE (v)-[:EVIDENCES_OBJECT]->(o);
