CREATE TABLE clientes (
  id_cliente INT,
  nome TEXT NOT NULL,
  cpf_cnpj VARCHAR(14),
  email TEXT,
  telefone TEXT,
  endereco TEXT,
  cidade TEXT,
  estado CHAR(2),
  data_cadastro DATE,
  status TEXT,
  ultima_atualizacao_dt TIMESTAMP
);
