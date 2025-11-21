-- ================================================
-- 03 - UPDATES E DELETES (SGSE)
-- ================================================

-- UPDATES ----------------------------------------

-- 1) Atualizar status de uma solicitação
UPDATE solicitacao
SET status = 'Concluída'
WHERE id_solicitacao = 1;

-- 2) Atualizar o cargo de um usuário
UPDATE usuario
SET cargo = 'Coordenador'
WHERE id_usuario = 2;

-- 3) Alterar parecer de análise de risco
UPDATE analyserisco
SET parecer = 'Risco revisado – moderado'
WHERE id_analise = 2;


-- DELETES ----------------------------------------

-- 1) Deletar documento específico
DELETE FROM documento
WHERE id_documento = 3;

-- 2) Deletar solicitações já concluídas (exemplo)
DELETE FROM solicitacao
WHERE status = 'Concluída'
  AND id_solicitacao NOT IN (SELECT solicitacao_id FROM documento)
  AND id_solicitacao NOT IN (SELECT solicitacao_id FROM analyserisco);

-- 3) Deletar usuários sem solicitações vinculadas
DELETE FROM usuario
WHERE id_usuario NOT IN (SELECT usuario_id FROM solicitacao);
