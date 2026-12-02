-- Reseta o banco para evitar conflitos de tabelas já existentes
DROP DATABASE IF EXISTS habit_flow;

-- Criação do Banco de Dados
CREATE DATABASE habit_flow;
USE habit_flow;

-- 1. Tabela de Usuários (Perfil do Clayton e futuros usuários)
CREATE TABLE usuarios (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    idade INT NOT NULL,
    profissao VARCHAR(100) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- 2. Tabela de Hábitos e Protocolos Diários
CREATE TABLE habitos (
    id INT AUTO_INCREMENT PRIMARY KEY,
    usuario_id INT NOT NULL,
    titulo VARCHAR(150) NOT NULL,
    categoria ENUM('Treino', 'Dieta', 'Hidratação', 'Suplementação', 'Trabalho') NOT NULL,
    horario TIME NOT NULL,
    status BOOLEAN DEFAULT FALSE,
    data_registro DATE NOT NULL,
    FOREIGN KEY (usuario_id) REFERENCES usuarios(id) ON DELETE CASCADE
);

-- 3. Tabela de Acompanhamento de Refeições e Marmitas (Corrigida com tipo_refeicao)
CREATE TABLE refeicoes (
    id INT AUTO_INCREMENT PRIMARY KEY,
    usuario_id INT NOT NULL,
    descricao_refeicao TEXT NOT NULL,
    tipo_refeicao VARCHAR(50),
    horario_previsto TIME NOT NULL,
    consumida BOOLEAN DEFAULT FALSE,
    data DATE NOT NULL,
    FOREIGN KEY (usuario_id) REFERENCES usuarios(id) ON DELETE CASCADE
);

-- 4. Tabela de Treinos (sessões de treino do dia)
CREATE TABLE treinos (
    id INT AUTO_INCREMENT PRIMARY KEY,
    usuario_id INT NOT NULL,
    nome VARCHAR(100) NOT NULL,
    grupo_muscular ENUM('Peito', 'Costas', 'Pernas', 'Ombros', 'Braços', 'Abdômen', 'Full Body') NOT NULL,
    data_treino DATE NOT NULL,
    horario_inicio TIME NOT NULL,
    duracao_minutos INT,
    concluido BOOLEAN DEFAULT FALSE,
    observacoes TEXT,
    FOREIGN KEY (usuario_id) REFERENCES usuarios(id) ON DELETE CASCADE
);

-- 5. Tabela de Exercícios (catálogo reutilizável)
CREATE TABLE exercicios (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    grupo_muscular ENUM('Peito', 'Costas', 'Pernas', 'Ombros', 'Braços', 'Abdômen', 'Full Body') NOT NULL,
    equipamento VARCHAR(100) NOT NULL
);

-- 6. Tabela de Séries (cada série executada dentro de um treino)
CREATE TABLE series (
    id INT AUTO_INCREMENT PRIMARY KEY,
    treino_id INT NOT NULL,
    exercicio_id INT NOT NULL,
    numero_serie INT NOT NULL,
    repeticoes INT NOT NULL,
    carga_kg DECIMAL(5,2) NOT NULL,
    descanso_segundos INT DEFAULT 60,
    concluida BOOLEAN DEFAULT FALSE,
    FOREIGN KEY (treino_id) REFERENCES treinos(id) ON DELETE CASCADE,
    FOREIGN KEY (exercicio_id) REFERENCES exercicios(id) ON DELETE CASCADE
);

-- 7. Tabela de Cardio (pode estar ligado a um treino ou ser avulso)
CREATE TABLE cardio (
    id INT AUTO_INCREMENT PRIMARY KEY,
    usuario_id INT NOT NULL,
    treino_id INT NULL,
    tipo ENUM('Esteira', 'Bicicleta', 'Corrida', 'Caminhada', 'Elíptico', 'Outro') NOT NULL,
    duracao_minutos INT NOT NULL,
    distancia_km DECIMAL(5,2),
    calorias_gastas INT,
    frequencia_cardiaca_media INT,
    horario TIME NOT NULL,
    data DATE NOT NULL,
    FOREIGN KEY (usuario_id) REFERENCES usuarios(id) ON DELETE CASCADE,
    FOREIGN KEY (treino_id) REFERENCES treinos(id) ON DELETE SET NULL
);

-- 8. Tabela de Acompanhamento Físico (Peso e Medidas para Preparação)
CREATE TABLE evolucao_fisica (
    id INT AUTO_INCREMENT PRIMARY KEY,
    usuario_id INT NOT NULL,
    peso_kg DECIMAL(5,2) NOT NULL,
    percentual_gordura DECIMAL(4,2),
    observacoes VARCHAR(255), 
    data_registro DATE NOT NULL,
    FOREIGN KEY (usuario_id) REFERENCES usuarios(id) ON DELETE CASCADE
);

-- 9. Tabela de Métricas Diárias (Água e Sono)
CREATE TABLE metricas_diarias (
    id INT AUTO_INCREMENT PRIMARY KEY,
    usuario_id INT NOT NULL,
    agua_consumida_ml INT DEFAULT 0,
    meta_agua_ml INT NOT NULL,
    horas_sono DECIMAL(3,1),
    qualidade_sono ENUM('Ruim', 'Regular', 'Boa', 'Excelente'),
    data_registro DATE NOT NULL,
    FOREIGN KEY (usuario_id) REFERENCES usuarios(id) ON DELETE CASCADE
);

-- 1. Inserindo o perfil do Clayton
INSERT INTO usuarios (nome, idade, profissao) 
VALUES ('Clayton Rocha', 29, 'Fisiculturista e Personal Trainer');

-- 2. Inserindo hábitos e protocolos diários
INSERT INTO habitos (usuario_id, titulo, categoria, horario, status, data_registro) VALUES
(1, 'Tomar 500ml de água ao acordar', 'Hidratação', '06:30:00', TRUE, CURDATE()),
(1, 'Manipular polivitamínico e ômega 3', 'Suplementação', '07:00:00', TRUE, CURDATE()),
(1, 'Atendimento online para alunos', 'Trabalho', '09:00:00', FALSE, CURDATE()),
(1, 'Preparar marmitas da semana', 'Dieta', '14:00:00', FALSE, CURDATE());

-- 3. Inserindo as refeições do dia (marmitas)
INSERT INTO refeicoes (usuario_id, descricao_refeicao, tipo_refeicao, horario_previsto, consumida, data) VALUES
(1, '150g frango + 200g arroz branco + azeite', 'Café da Manhã / Refeição 1', '07:30:00', TRUE, CURDATE()),
(1, '200g patinho moído + 250g batata doce + brócolis', 'Almoço / Refeição 2', '12:00:00', TRUE, CURDATE()),
(1, 'Whey protein + 50g creme de arroz + 30g pasta de amendoim', 'Pré-Treino / Refeição 3', '15:30:00', FALSE, CURDATE()),
(1, '180g tilápia + 250g arroz branco + aspargos', 'Pós-Treino / Refeição 4', '19:30:00', FALSE, CURDATE());

-- 4. Inserindo a sessão de treino de musculação
INSERT INTO treinos (usuario_id, nome, grupo_muscular, data_treino, horario_inicio, duracao_minutos, concluido, observacoes) 
VALUES (1, 'Treino A - Peito e Tríceps', 'Peito', CURDATE(), '16:30:00', 75, FALSE, 'Focar na carga progressiva no supino reto.');

-- 5. Inserindo o catálogo de exercícios
INSERT INTO exercicios (nome, grupo_muscular, equipamento) VALUES
('Supino Reto com Barra', 'Peito', 'Barra e Banco'),
('Supino Inclinado com Halteres', 'Peito', 'Halteres'),
('Tríceps Corda na Polia', 'Braços', 'Polia');

-- 6. Inserindo as séries executadas no treino
INSERT INTO series (treino_id, exercicio_id, numero_serie, repeticoes, carga_kg, descanso_segundos, concluida) VALUES
(1, 1, 1, 12, 100.00, 90, TRUE),
(1, 1, 2, 10, 110.00, 90, TRUE),
(1, 1, 3, 8, 120.00, 120, FALSE),
(1, 2, 1, 12, 38.00, 60, FALSE);

-- 7. Inserindo o cardio do dia
INSERT INTO cardio (usuario_id, treino_id, tipo, duracao_minutos, distancia_km, calorias_gastas, frequencia_cardiaca_media, horario, data) 
VALUES (1, NULL, 'Esteira', 40, 4.50, 320, 135, '07:00:00', CURDATE());

-- 8. Inserindo o acompanhamento físico (peso em jejum)
INSERT INTO evolucao_fisica (usuario_id, peso_kg, percentual_gordura, observacoes, data_registro) 
VALUES (1, 92.50, 8.50, 'Peso em jejum pós-acordar. Retenção baixa.', CURDATE());

-- 9. Inserindo as métricas diárias (água e sono)
INSERT INTO metricas_diarias (usuario_id, agua_consumida_ml, meta_agua_ml, horas_sono, qualidade_sono, data_registro) 
VALUES (1, 3500, 5000, 7.5, 'Boa', CURDATE());

-- Consultas para ver os dados gerados
SELECT * FROM usuarios;
SELECT titulo, categoria, horario, status FROM habitos;
SELECT tipo_refeicao, descricao_refeicao, horario_previsto, consumida FROM refeicoes;

SELECT 
    t.nome AS treino,
    e.nome AS exercicio,
    s.numero_serie,
    s.repeticoes,
    s.carga_kg,
    s.concluida
FROM series s
JOIN treinos t ON s.treino_id = t.id
JOIN exercicios e ON s.exercicio_id = e.id;

SELECT * FROM evolucao_fisica;
SELECT * FROM metricas_diarias;