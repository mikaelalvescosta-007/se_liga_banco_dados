-- ==========================================
-- 1 TABELA: medico
-- ==========================================
CREATE TABLE medico (
  id_medico SERIAL PRIMARY KEY,
  nome VARCHAR(250) NOT NULL,
  especialidade VARCHAR(50) DEFAULT 'ORTOPEDISTA',
  data_cadastro TIMESTAMP DEFAULT CURRENT_TIMESTAMP
):
-- ==========================================
-- 2 TABELA: paciente
-- ==========================================
CREATE TABLE paciente(
  id_paciente SERIAL PRIMARY KEY,
  nome VARCHAR(250) NOT NULL,
  cpf VARCHAR(14) NOT NULL,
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
  
   CONSTRAINT fk_consulta_medico FOREIGN KEY (id_medico) REFERENCES medico (id_medico),
   CONSTRAINT fk_consulta_paciente FOREIGN KEY (id_paciente) REFERENCES paciente (id_paciente),
   CONSTRAINT uq_consulta_medico_horario UNIQUE (id_medico, data_consulta, horario),
   CONSTRAINT ck_consulta_horario CHECK (horario IN (9, 10, 12, 13, 15))
);
-- ==========================================
-- 4 INSERTS INICIAIS
-- ==========================================
INSERT INTO medico (nome, especialidade) VALUES
('Dr. Marcos', 'Ortopedista'),
('Dr. Gustavo', 'Cardiologia');

INSERT INTO paciente (nome, cpf) VALUES
('Ana Silva', '111.111.111-11'),
('Bruno Costa', '222.222.222-22'),
('Carla Souza', '333.333.333-33'),
('Diego Lima', '444.444.444-44'),
('Elena Rocha', '555.555.555-55');

INSERT INTO consulta (id_medico, id_paciente, data_consulta, horario) VALUES
(1, 1, '2026-12-11', 9),
(2, 2, '2026-12-11', 12);
