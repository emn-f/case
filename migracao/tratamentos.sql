-- Tabela de origem
select * from clientes_legacy;

-- Criando tabela com mesma estrutura para tratamento dos dados
create table clientes_stag
select * from clientes_legacy;

-- Tratamento das colunas
SELECT * FROM clientes_stag;

-- Tratamento de nome do cliente
UPDATE clientes_stag
SET nome = TRIM(nome)

UPDATE clientes_stag
SET nome = REPLACE(nome,"  "," ")

-- Correção na codificação
UPDATE clientes_stag
SET nome = CONVERT(BINARY CONVERT(nome USING latin1) USING utf8)
WHERE nome LIKE '%Ã%';

UPDATE clientes_stag
SET cidade = CONVERT(BINARY CONVERT(cidade USING latin1) USING utf8)
WHERE cidade LIKE '%Ã%';

-- Tratamento de CPF, CNPJ e Telefone
UPDATE clientes_stag
SET cpf_cnpj = REGEXP_REPLACE(cpf_cnpj, '[^0-9]', '')

UPDATE clientes_stag
SET telefone = REGEXP_REPLACE(telefone, '[^0-9]', '')

ALTER TABLE clientes_stag
ADD COLUMN obs text

UPDATE clientes_stag
SET obs = CONCAT("CPF/CNPJ anterior ( )",str2,...)cpf_cnpj
WHERE LENGTH(cpf_cnpj) NOT IN (11,14);

UPDATE clientes_stag
SET cpf_cnpj = null
WHERE LENGTH(cpf_cnpj) NOT IN (11,14) and obs is not null;


-- Tratamento de status do cliente
UPDATE clientes_stag
SET status = (CASE
	WHEN status IN('ATIVO','A','1') THEN 'ATIVO'
	WHEN status IN('INATIVO','0') THEN 'INATIVO'
	WHEN status = 'PENDENTE' THEN 'PENDENTE'
END)

-- Tratamento na cidade
UPDATE clientes_stag
SET estado = UPPER(estado)
	
UPDATE clientes_stag
SET estado = 'BA'
WHERE LENGTH(estado) > 2 AND estado LIKE "BA%"

-- Tratamento das datas de cadastro
UPDATE clientes_stag
SET data_cadastro = (CASE
	WHEN data_cadastro REGEXP '^[0-9]{10}$' THEN DATE(FROM_UNIXTIME(CAST(data_cadastro AS UNSIGNED)))
	WHEN data_cadastro REGEXP '^[0-9]{4}-[0-9]{2}-[0-9]{2}$' THEN STR_TO_DATE(data_cadastro, '%Y-%m-%d')
	WHEN data_cadastro REGEXP '^[0-9]{2}/[0-9]{2}/[0-9]{4}$' THEN STR_TO_DATE(data_cadastro, '%d/%m/%Y')
	ELSE NULL
END)

-- Tratamento específico para datas de atualização do cadastro
ALTER TABLE clientes_stag
ADD COLUMN ultima_atualizacao_dt DATETIME NULL;

UPDATE clientes_stag
SET ultima_atualizacao_dt = (CASE
	WHEN ultima_atualizacao REGEXP '^[0-9]{10}$' THEN FROM_UNIXTIME(CAST(ultima_atualizacao AS UNSIGNED))
  WHEN ultima_atualizacao REGEXP '^[0-9]{4}-[0-9]{2}-[0-9]{2}T[0-9]{2}:[0-9]{2}:[0-9]{2}$' THEN STR_TO_DATE(ultima_atualizacao, '%Y-%m-%dT%H:%i:%s')
	WHEN ultima_atualizacao REGEXP '^[0-9]{4}-[0-9]{2}-[0-9]{2} [0-9]{2}:[0-9]{2}:[0-9]{2}$' THEN STR_TO_DATE(ultima_atualizacao, '%Y-%m-%d %H:%i:%s')
	WHEN ultima_atualizacao REGEXP '^[0-9]{2}/[0-9]{2}/[0-9]{4} [0-9]{2}:[0-9]{2}$' THEN STR_TO_DATE(ultima_atualizacao, '%d/%m/%Y %H:%i')
	WHEN ultima_atualizacao REGEXP '^[0-9]{4}-[0-9]{2}-[0-9]{2}$' THEN STR_TO_DATE(ultima_atualizacao, '%Y-%m-%d')
	ELSE NULL
END);




