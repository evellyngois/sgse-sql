-- =========================================
-- 01 - INSERÇÃO DE DADOS INICIAIS (SGSE)
-- =========================================

-- EMPRESAS
INSERT INTO empresa (id_empresa, nome, atividade, faturamento, endereco)
VALUES
 (1, 'Seguradora Alpha', 'Seguros Empresariais', 4500000.00, 'Rua Central, 100'),
 (2, 'Transporte Ideal', 'Transportes de Carga', 900000.00, 'Avenida Brasil, 2500'),
 (3, 'Industria Sol', 'Metalúrgica', 1200000.00, 'Rua das Torres, 55');

-- USUÁRIOS
INSERT INTO usuario (id_usuario, nome, email, cargo)
VALUES
 (1, 'Maria Silva', 'maria@empresa.com', 'Analista'),
 (2, 'João Pedro', 'joao@empresa.com', 'Supervisor'),
 (3, 'Ana Clara', 'ana@empresa.com', 'Assistente');

-- SOLICITAÇÕES
INSERT INTO solicitacao (id_solicitacao, data_envio, status, observacoes, empresa_id, usuario_id)
VALUES
 (1, '2025-01-10', 'Pendente', 'Solicitação inicial', 1, 1),
 (2, '2025-01-12', 'Em Análise', 'Complemento necessário', 2, 2),
 (3, '2025-01-13', 'Pendente', 'Aguardando documentos', 3, 3);

-- DOCUMENTOS
INSERT INTO documento (id_documento, tipo, nome_arquivo, data_envio, solicitacao_id)
VALUES
 (1, 'PDF', 'apolice_1.pdf', '2025-01-10', 1),
 (2, 'PDF', 'laudo_2.pdf', '2025-01-12', 2),
 (3, 'Imagem', 'foto_3.png', '2025-01-13', 3);

-- RESPONSÁVEIS
INSERT INTO responsavel (id_responsavel, nome, cargo)
VALUES
 (1, 'Carlos Almeida', 'Analista de Risco'),
 (2, 'Juliana Torres', 'Gerente de Subscrição');

-- ANÁLISE DE RISCO
INSERT INTO analyserisco (id_analise, parecer, data_analise, solicitacao_id, responsavel_id)
VALUES
 (1, 'Risco moderado', '2025-01-15', 1, 1),
 (2, 'Risco alto', '2025-01-16', 2, 2),
 (3, 'Risco baixo', '2025-01-17', 3, 1);
