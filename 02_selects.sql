-- =======================================================
-- 02 - CONSULTAS SELECT (SGSE)
-- =======================================================

-- 1) Listar todas as solicitações com nome da empresa
SELECT s.id_solicitacao, e.nome AS empresa, s.status, s.data_envio
FROM solicitacao s
JOIN empresa e ON s.empresa_id = e.id_empresa;

-- 2) Documentos enviados por solicitação (com filtro)
SELECT d.nome_arquivo, d.tipo, s.id_solicitacao
FROM documento d
JOIN solicitacao s ON d.solicitacao_id = s.id_solicitacao
WHERE s.status = 'Pendente';

-- 3) Solicitações ordenadas pela data mais recente
SELECT id_solicitacao, status, data_envio
FROM solicitacao
ORDER BY data_envio DESC
LIMIT 5;

-- 4) Análises com nome do responsável
SELECT a.id_analise, a.parecer, r.nome AS responsavel
FROM analyserisco a
JOIN responsavel r ON a.responsavel_id = r.id_responsavel;

-- 5) Quantidade de solicitações por usuário
SELECT u.nome, COUNT(s.id_solicitacao) AS total_solicitacoes
FROM usuario u
LEFT JOIN solicitacao s ON s.usuario_id = u.id_usuario
GROUP BY u.nome;
