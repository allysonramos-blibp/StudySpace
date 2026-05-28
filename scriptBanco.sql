DROP DATABASE IF EXISTS studyflow_db;
CREATE DATABASE studyflow_db;
USE studyflow_db;

CREATE TABLE tarefas (
    id INT AUTO_INCREMENT PRIMARY KEY,
    titulo VARCHAR(255) NOT NULL,
    materia VARCHAR(100),
    status BOOLEAN DEFAULT FALSE,
    data_criacao TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO tarefas (titulo, materia) VALUES ('Configurar ambiente Node.js e Express', 'Programação Web');

CREATE TABLE posts (
    id INT AUTO_INCREMENT PRIMARY KEY,
    titulo VARCHAR(255) NOT NULL,
    conteudo TEXT NOT NULL,
    imagem_url VARCHAR(255),
    data_publicacao TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO posts (titulo, conteudo, imagem_url) VALUES 
('Técnica Pomodoro', 'A Técnica Pomodoro é um método de gerenciamento de tempo que utiliza um cronômetro para dividir o trabalho em intervalos de 25 minutes, separados por breves descansos de 5 minutos. Essa abordagem ajuda a manter o foco total e evita a exaustão mental durante longas jornadas de estudo.', 'https://images.unsplash.com/photo-1516321318423-f06f85e504b3?w=600'),
('Como organizar sua semana', 'Organizar sua rotina com ferramentas como o Google Calendar ou Trello pode mitigar a ansiedade acadêmica. Planeje blocos fixos para revisões, descanso e projetos práticos logo no início da semana, transformando metas abstratas em tarefas diárias executáveis.', 'https://images.unsplash.com/photo-1506784983877-45594efa4cbe?w=600'),
('Melhores linguagens para 2026', 'O ecossistema de desenvolvimento continua aquecido. No ecossistema corporativo e backend robusto, o ecossistema Java com Spring Boot mantém soberania absoluta, enquanto o ecossistema JavaScript/TypeScript com Node.js e React lidera aplicações web dinâmicas e escaláveis.', 'https://images.unsplash.com/photo-1555066931-4365d14bab8c?w=600'),
('Saúde Mental na Faculdade', 'Manter o alto desempenho em Análise e Desenvolvimento de Sistemas exige equilíbrio. O burnout técnico surge quando ignoramos pausas e lazer. Estabeleça limites saudáveis entre codificar noites adentro e descansar a mente.', 'https://images.unsplash.com/photo-1506126613408-eca07ce68773?w=600'),
('O que é Clean Code?', 'Código limpo é aquele que pode ser facilmente compreendido e mantido por qualquer desenvolvedor da equipe. Princípios como nomes significativos para variáveis, funções pequenas de responsabilidade única e refatoração constante diferenciam um sênior de um amador.', 'https://images.unsplash.com/photo-1607799279861-4dd421887fb3?w=600'),
('Backend vs Frontend', 'Enquanto o Frontend lida com a experiência do usuário, interfaces em React e acessibilidade visual, o Backend gerencia as regras de negócio, APIs RESTful, segurança e persistência de dados utilizando arquiteturas eficientes de servidores.', 'https://images.unsplash.com/photo-1627398242454-45a1465c2020?w=600'),
('Dicas de SQL Eficiente', 'Bancos de dados relacionais são o coração de sistemas complexos. Entender como mapear índices adequados, estruturar relacionamentos e otimizar queries com INNER JOINs evita gargalos catastróficos de performance na produção de software.', 'https://images.unsplash.com/photo-1544383835-bda2bc66a55d?w=600'),
('Dominando Git e GitHub', 'O Git vai muito além dos comandos git add e commit. O controle de versão profissional envolve gerenciamento estratégico de ramificações (branches), resolução limpa de conflitos de merge e a documentação clara de Pull Requests em repositórios remotos.', 'https://images.unsplash.com/photo-1618401471353-b98afee0b2eb?w=600'),
('Hiperfoco nos Estudos', 'O fluxo de desenvolvimento exige concentração ininterrupta. Notificações de redes sociais destroem o raciocínio lógico necessário para resolver bugs. Utilize técnicas de bloqueio de distrações digitais para blindar sua produtividade.', 'https://images.unsplash.com/photo-1522071820081-009f0129c71c?w=600'),
('Preparação Eficiente para Provas', 'Estudar de véspera gera retenção de curto prazo. Para fixar conceitos complexos como Orientação a Objetos ou Padrões de Projeto, utilize a prática distribuída: crie pequenos softwares, codifique exercícios práticos e aplique testes contínuos.', 'https://images.unsplash.com/photo-1434030216411-0b793f4b4173?w=600'),
('Como Construir seu Portfólio', 'O seu portfólio no GitHub é seu verdadeiro currículo na área de tecnologia. Documente seus projetos fullstack com arquivos README.md detalhados, explicando o problema de negócio resolvido, arquitetura de software desenhada e tecnologias empregadas.', 'https://images.unsplash.com/photo-1586281380349-632531db7ed4?w=600'),
('Dark Mode e Conforto Visual', 'Utilizar temas escuros reduz o cansaço visual (eyestrain) em ambientes de baixa luminosidade, protegendo a visão de desenvolvedores que passam longas horas olhando para o editor de código, além de auxiliar discretamente na economia de bateria.', 'https://images.unsplash.com/photo-1515378791036-0648a3ef77b2?w=600');

CREATE TABLE pagina_inicial (
    id INT AUTO_INCREMENT PRIMARY KEY,
    titulo VARCHAR(255) NOT NULL,
    descricao TEXT NOT NULL,
    subtitulo_recursos VARCHAR(255) NOT NULL,
    txt_tarefas VARCHAR(255) NOT NULL,
    txt_progresso VARCHAR(255) NOT NULL,
    txt_blog VARCHAR(255) NOT NULL,
    titulo_dicas VARCHAR(255) NOT NULL,
    txt_dicas TEXT NOT NULL,
    titulo_materiais VARCHAR(255) NOT NULL,
    desc_materiais TEXT NOT NULL,
    sub_recursos_materiais VARCHAR(255) NOT NULL,
    tarefas_materiais VARCHAR(255) NOT NULL,
    progresso_materiais VARCHAR(255) NOT NULL,
    blog_materiais VARCHAR(255) NOT NULL,
    titulo_dicas_materiais VARCHAR(255) NOT NULL,
    txt_dicas_materiais TEXT NOT NULL
);

INSERT INTO pagina_inicial (
    id, titulo, descricao, subtitulo_recursos, txt_tarefas, txt_progresso, txt_blog, titulo_dicas, txt_dicas,
    titulo_materiais, desc_materiais, sub_recursos_materiais, tarefas_materiais, progresso_materiais, blog_materiais, titulo_dicas_materiais, txt_dicas_materiais
) VALUES (
    1,
    'Organize sua Vida Acadêmica com Inteligência',
    'O StudySpace é um ecossistema completo desenvolvido para transformar a rotina de estudantes e desenvolvedores. A plataforma centraliza o gerenciamento de suas obrigações diárias, permitindo rastrear o progresso de atividades, mitigar a sobrecarga de tarefas e fornecer um hub dinâmico de artigos e conhecimentos técnicos essenciais.',
    'Recursos Estruturados da Plataforma',
    'Gerenciamento de Atividades: Crie, categorize e monitore seus prazos acadêmicos em um CRUD simples e intuitivo.',
    'Controle de Produtividade: Monitore em tempo real o status de pendências e tarefas concluídas para otimizar seu tempo.',
    'Hub de Conhecimento: Acesse de forma síncrona dicas, artigos de arquitetura de software e guias de carreira armazenados no banco de dados.',
    'Construído com Arquitetura de Mercado',
    'Muito além de um organizador, o StudySpace simula um produto real de mercado. Ele integra uma interface responsiva a um backend robusto em Node.js com persistência relacional em MySQL, garantindo escalabilidade, integridade de dados e uma experiência fluida para o usuário.',
    'Hub Centralizado de Conhecimento Técnico',
    'Explore uma curadoria avançada de materiais focados em engenharia de software, produtividade dev, e boas práticas de arquitetura de código. Este espaço foi construído para servir como base de consulta dinâmica dos artigos e metodologias armazenadas em tempo real em nossa infraestrutura de banco de dados relacional.',
    'O Que Você Encontrará Nesta Seção:',
    'Guias Práticos de Ferramental: Tutoriais detalhados de versionamento com Git/GitHub e modelagem de dados.',
    'Arquitetura de Softwares: Discussões profundas sobre conceitos de Clean Code, padrões de projetos e boas práticas.',
    'Metodologias de Alta Performance: Técnicas validadas de foco e organização para alavancar sua carreira técnica.',
    'Educação Tecnológica Dinâmica',
    'Todos os tópicos técnicos exibidos abaixo são consumidos de forma síncrona diretamente da nossa camada de dados MySQL, simulando perfeitamente as demandas estruturais de um produto de software real de mercado.'
);

CREATE TABLE equipe (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(150) NOT NULL,
    descricao TEXT NOT NULL,
    imagem_url VARCHAR(255) NOT NULL
);

INSERT INTO equipe (nome, descricao, imagem_url) VALUES 
('Allyson Ramos Ananias', 'Desenvolvedor Fullstack formado em Análise e Desenvolvimento de Sistemas. Especialista em projetar e construir arquiteturas modernas e escaláveis. Possui sólida experiência prática integrando ecossistemas robustos no Backend — com Java Spring Boot, Node.js, e bancos de dados relacionais (MySQL e PostgreSQL) — a interfaces web reativas desenvolvidas em React, além de soluções mobile escaláveis para o ecossistema Android.', 'imagens/allyson.jpeg'),
('Amanda Rezende Ferreira de Araújo', 'Estudante de Análise e Desenvolvimento de Sistemas, com experiência na área administrativa e forte atuação em organização de processos e atendimento ao público. Possui facilidade em aprender novas ferramentas e se adaptar a diferentes desafios, sempre buscando soluções eficientes e práticas. Atua no desenvolvimento web com foco em criar soluções digitais funcionais, organizadas e com excelente experiência para o usuário (UX/UI).', 'imagens/amanda.jpeg');

USE studyflow_db;

UPDATE posts 
SET imagem_url = 'https://images.unsplash.com/photo-1605379399642-870262d3d051?w=600&auto=format&fit=crop' 
WHERE id = 6;