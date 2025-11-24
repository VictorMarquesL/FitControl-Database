-- ==============================
-- TABELA: PLANO
-- ==============================
INSERT INTO Plano (nome_plano, valor, duracao_meses) VALUES
('Mensal', 99.90, 1),
('Trimestral', 249.90, 3),
('Semestral', 449.90, 6),
('Anual', 799.90, 12);

INSERT INTO Professor (nome, especialidade, telefone, email) VALUES
('Carlos Mendes', 'Musculação', '11987654321', 'carlos@fitcontrol.com'),
('Fernanda Souza', 'Pilates', '11912345678', 'fernanda@fitcontrol.com'),
('Ricardo Almeida', 'Crossfit', '11999887766', 'ricardo@fitcontrol.com');

INSERT INTO Aluno (nome, data_nascimento, telefone, email, data_cadastro, id_plano) VALUES
('João Silva', '1998-05-10', '11911112222', 'joao@gmail.com', CURDATE(), 1),
('Mariana Costa', '1995-11-21', '11922223333', 'mariana@gmail.com', CURDATE(), 2),
('Pedro Martins', '2000-03-15', '11933334444', 'pedro@gmail.com', CURDATE(), 1),
('Ana Oliveira', '1988-08-19', '11944445555', 'ana@gmail.com', CURDATE(), 4);

INSERT INTO Aula (id_professor, nome_aula, horario, capacidade_maxima) VALUES
(1, 'Musculação Intensiva', '2025-03-01 09:00:00', 20),
(2, 'Pilates Avançado', '2025-03-01 10:00:00', 15),
(3, 'Crossfit Endurance', '2025-03-02 19:00:00', 25);

INSERT INTO Pagamento (id_aluno, data_pagamento, valor_pago, status_pagamento) VALUES
(1, '2025-02-01', 99.90, 'Pago'),
(2, '2025-02-01', 249.90, 'Pago'),
(3, '2025-02-10', 99.90, 'Pendente'),
(4, '2025-02-05', 799.90, 'Pago');

INSERT INTO Presenca (id_aluno, id_aula, data_presenca, status) VALUES
(1, 1, '2025-03-01', 'Presente'),
(2, 2, '2025-03-01', 'Presente'),
(3, 3, '2025-03-02', 'Ausente'),
(4, 1, '2025-03-01', 'Presente');
