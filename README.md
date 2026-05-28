
```markdown
# StudySpace 🚀

O **StudySpace** é um ecossistema digital completo projetado para otimizar a rotina académica e de desenvolvimento de estudantes. A plataforma une o gerenciamento prático de obrigações diárias a um hub dinâmico de artigos técnicos e dicas sobre engenharia de software, consumidos em tempo real a partir de uma infraestrutura de banco de dados relacional.

A aplicação foi desenvolvida seguindo o modelo de **Single Page Application (SPA)**, onde a navegação entre as secções ocorre de forma fluida e assíncrona através de chamadas AJAX, sem a necessidade de recarregar a página.

---

## 🛠️ Tecnologias Utilizadas

O projeto foi construído utilizando conceitos modernos de arquitetura de software, separação de responsabilidades e manipulação dinâmica do DOM:

- **Frontend:** HTML5, CSS3 (Design responsivo) e JavaScript Clássico.
- **Bibliotecas Client-side:** jQuery (utilizado para a animação do Slider de imagens da Home e para o efeito Sanfona do FAQ).
- **Backend:** Node.js com o framework Express.
- **Banco de Dados:** MySQL (Persistência relacional, modelagem de tabelas e consultas filtradas por parâmetros).
- **Comunicação Cliente-Servidor:** Fetch API e AJAX para requisições assíncronas sob demanda.

---

## 🏗️ Estrutura do Banco de Dados (`studyflow_db`)

O banco de dados é composto por tabelas estruturadas que alimentam a interface dinamicamente de acordo com a navegação do utilizador:

1. **`pagina_inicial`**: Centraliza os textos institucionais e descritivos da página Home.
2. **`equipe`**: Gerencia os perfis, descrições e caminhos das imagens dos desenvolvedores.
3. **`posts`**: Contém os 12 artigos informativos do blog, agora estendidos com a coluna `categoria` (`frontend`, `backend`, `metodologias`) para suportar a filtragem em tempo real.
4. **`tarefas`**: Estrutura preparada para o armazenamento de atividades académicas.

---

## 🔥 Diferenciais Técnicos Implementados

Para elevar o nível do projeto para um padrão de mercado, foram implementados os seguintes recursos:
- **Navegação AJAX sob Demanda:** Os dados de cada página só são requisitados ao servidor no momento exato em que o utilizador clica no menu, reduzindo o tráfego de dados inicial e otimizando a performance.
- **Filtros Dinâmicos no Blog:** Botões de categorias na secção de Materiais que realizam requisições assíncronas passando *Query Strings* (`/api/posts?categoria=backend`). O backend processa a query e o MySQL filtra os registos em tempo real sem qualquer *refresh* de ecrã.
- **Fallback de Imagens (Tratamento de Erros):** Mecanismo no Frontend que intercetará falhas caso algum link de imagem externo quebre, substituindo-o automaticamente por uma imagem padrão estável via evento `onerror`.

---

## 🚀 Como Rodar o Projeto Localmente

Siga o passo a passo abaixo para configurar o ambiente e executar a aplicação na sua máquina:

### Pré-requisitos
Antes de começar, certifique-se de que tem instalado:
- [Node.js](https://nodejs.org/) (versão 16 ou superior)
- [MySQL Server](https://dev.mysql.com/downloads/mysql/)

### Passo 1: Configurar a Base de Dados
1. Abra o seu **MySQL Workbench** (ou ferramenta equivalente).
2. Execute o script de criação da base de dados e inserção de dados iniciais.
3. Certifique-se de aplicar o patch de categorias executando os seguintes comandos para ativar os filtros:
```sql
USE studyflow_db;
ALTER TABLE posts ADD COLUMN categoria VARCHAR(50) DEFAULT 'frontend';
UPDATE posts SET categoria = 'metodologias' WHERE id IN (1, 2, 4, 9, 10, 12);
UPDATE posts SET categoria = 'backend' WHERE id IN (3, 5, 7, 8);
UPDATE posts SET categoria = 'frontend' WHERE id IN (6, 11);

```

### Passo 2: Instalar as Dependências

Abra o terminal na pasta raiz do projeto (onde o ficheiro `server.js` se encontra) e instale os módulos necessários rodando:

```bash
npm install express mysql2

```

### Passo 3: Configurar Credenciais

Abra o ficheiro `server.js` e valide os campos de ligação ao banco se estiver a utilizar credenciais ou portas personalizadas no seu MySQL local:

```javascript
const db = mysql.createConnection({
    host: 'localhost',
    user: 'root',      // O seu utilizador MySQL
    password: '',      // A sua password MySQL
    database: 'studyflow_db'
});

```

### Passo 4: Inicializar o Servidor

No terminal da raiz do projeto, execute o comando:

```bash
node server.js

```

O terminal exibirá as confirmações:

> `Conectado ao banco de dados MySQL.`
> `Servidor rodando perfeitamente em http://localhost:3000`

### Passo 5: Aceder à Aplicação

Abra o seu navegador web e aceda ao endereço:
👉 **[http://localhost:3000](https://www.google.com/search?q=http://localhost:3000)**

*(Dica: Utilize as teclas `Ctrl + F5` no navegador para garantir que o cache antigo seja limpo e todos os recursos carreguem atualizados).*

---

## 👥 Desenvolvedores do Projeto

A aplicação foi planeada, modelada e desenvolvida de forma colaborativa, aplicando rigorosas práticas de divisão full-stack:

* **Allyson Ramos Ananias** - *Desenvolvedor Fullstack & Engenharia de Dados*
* **Amanda Rezende Ferreira de Araújo** - *Desenvolvedora Web & UX/UI Designer*

```

```