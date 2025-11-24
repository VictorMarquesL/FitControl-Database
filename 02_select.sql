SELECT A.nome AS aluno, P.nome_plano, P.valor
FROM Aluno A
JOIN Plano P ON A.id_plano = P.id_plano;

SELECT Au.nome_aula, Pr.nome AS professor, Au.horario
FROM Aula Au
JOIN Professor Pr ON Au.id_professor = Pr.id_professor
ORDER BY Au.horario;

SELECT * FROM Pagamento
WHERE status_pagamento = 'Pendente';

SELECT nome, data_cadastro
FROM Aluno
ORDER BY data_cadastro DESC
LIMIT 2;

SELECT A.nome AS aluno, Au.nome_aula, Pr.status
FROM Presenca Pr
JOIN Aluno A ON Pr.id_aluno = A.id_aluno
JOIN Aula Au ON Pr.id_aula = Au.id_aula;
