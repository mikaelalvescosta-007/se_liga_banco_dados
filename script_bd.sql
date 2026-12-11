-- ==========================================
-- 1 TABELA: medico
-- ==========================================
CREATE TABLE medico (
  id_medico SERIAL PRIMARY KEY,
  nome VARCHAR(250) not null,
  especialidade VARCHAR(50) DEFAULT 'ORTOPEDISTA',
  data_cadastro TIMESTAMP DEFAULT CURRENT_TIMESTAMP
):
-- ==========================================
-- 2 TABELA: paciente
-- ==========================================
CREATE TABLE paciente(
  id_paciente SERIAL PRIMARY KEY,
  nome VARCHAR(250) not null,
  cpf VARCHAR(14) not null,
  data_cadastro TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  CONSTRAINT uq_paciente_cpf UNIQUE (cpf)
):
-- ==========================================
-- 3 TABELA: consulta
-- ==========================================
CREATE TABLE consulta (
  id_consulta SERIAL PRIMARY KEY,
  id_medico INT NOT NULL,
  id_paciente INT NOT NULL,
  data_consulta DATE NOT NULL,
  horario INT NOT NULL,
  status VARCHAR(20) DEFAULT 'AGENDADA',
  data_cadastro TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
);
