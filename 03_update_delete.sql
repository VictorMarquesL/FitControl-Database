UPDATE Professor
SET telefone = '11955556666'
WHERE id_professor = 1;

UPDATE Pagamento
SET status_pagamento = 'Pago'
WHERE id_pagamento = 3;

UPDATE Aula
SET capacidade_maxima = 30
WHERE id_aula = 3;

DELETE FROM Presenca
WHERE status = 'Ausente';

DELETE FROM Pagamento
WHERE status_pagamento = 'Pendente';

DELETE FROM Aula
WHERE capacidade_maxima < 10;
