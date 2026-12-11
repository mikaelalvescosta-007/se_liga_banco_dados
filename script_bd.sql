-- ==========================================
-- 1 TABELA: medico
-- ==========================================
CREATE TABLE medico (
  id_medico SERIAL PRIMARY KEY,
  nome VARCHAR(100) not null,
  especialidade VARCHAR(50) DEFAULT 'ORTOPEDISTA',
  data_cadastro TIMESTAMP DEFAULT CURRENT_TIMESTAMP
):
-- ==========================================
-- 2 TABELA: paciente
-- ==========================================
CREATE TABLE paciente(

):

