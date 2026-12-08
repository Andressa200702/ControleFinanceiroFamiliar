# 💰 Financias — Sistema de Controle Financeiro Familiar

### 📌 Sobre o projeto

O **Financias** é uma API REST desenvolvida em Java com Spring Boot, com o objetivo de facilitar o gerenciamento financeiro familiar.

O sistema permite cadastrar usuários administradores e seus dependentes, registrar despesas fixas e variáveis e acompanhar os gastos por meio de consultas mensais e anuais.

A aplicação possui controle de acesso por perfil, garantindo que apenas o administrador possa realizar operações de cadastro, atualização e exclusão.

## 🚀 Funcionalidades

### 👤 Gerenciamento de contas
- Cadastro de usuários administradores.
- Login com autenticação JWT.
- Consulta dos dados da conta.
- Atualização de informações.
- Exclusão da conta.

### 👨‍👩‍👧 Gerenciamento de dependentes
- Cadastro de dependentes vinculados ao administrador.
- Listagem de dependentes.
- Atualização de informações.
- Exclusão de dependentes.
- Acesso somente para visualização.

### 💸 Gerenciamento de despesas
- Cadastro de despesas.
- Consulta e listagem de despesas.
- Atualização de registros.
- Exclusão de despesas.
- Classificação entre despesas fixas e variáveis.
- Validação de valores, datas e campos obrigatórios.

### 📊 Controle financeiro
- Consulta de gastos mensais.
- Consulta de gastos anuais.
- Separação entre despesas fixas e variáveis.
- Consolidação dos valores por mês.
- Exibição de meses sem despesas com valores zerados.

## 🛠️ Tecnologias utilizadas

- Java 17
- Spring Boot 4.1.1
- Spring Data JPA
- Hibernate
- MySQL
- Maven
- JWT (JSON Web Token)
- Lombok

## 🏗️ Estrutura do projeto

```text
src/main/java/com/horcurx3/
│
├── controller/
│   ├── AuthController.java
│   ├── ContaController.java
│   ├── DependenteController.java
│   ├── DespesaController.java
│   └── GastosFAController.java
│
├── enums/
│   ├── Perfil.java
│   └── TipoDespesa.java
│
├── model/
│   ├── entity/
│   └── request/
│
├── repository/
│
├── service/
│
└── util/
```

## 🔗 Principais endpoints

| Método | Endpoint | Funcionalidade |
|---|---|---|
| POST | `/contas` | Cadastrar administrador |
| POST | `/auth/login` | Realizar login |
| GET | `/contas/me` | Consultar conta |
| PUT | `/contas/me` | Atualizar conta |
| DELETE | `/contas/me` | Excluir conta |
| POST | `/dependentes` | Cadastrar dependente |
| GET | `/dependentes` | Listar dependentes |
| PUT | `/dependentes/{id}` | Atualizar dependente |
| DELETE | `/dependentes/{id}` | Excluir dependente |
| POST | `/despesas` | Cadastrar despesa |
| GET | `/despesas` | Listar despesas |
| GET | `/despesas/{id}` | Consultar despesa |
| PUT | `/despesas/{id}` | Atualizar despesa |
| DELETE | `/despesas/{id}` | Excluir despesa |
| GET | `/gastos/mensal` | Consultar gastos mensais |
| GET | `/gastos/anual` | Consultar gastos anuais |

## 🔐 Segurança

- Autenticação por token JWT.
- Tokens com tempo de expiração.
- Controle de permissões por perfil.
- Administradores possuem acesso às operações de escrita.
- Dependentes possuem acesso somente para consulta.
- Validação de acesso aos dados da própria família.

As rotas protegidas exigem o envio do token no cabeçalho:

```http
Authorization: Bearer SEU_TOKEN
```

## ⚙️ Como executar o projeto

### 1. Pré-requisitos

- Java JDK 17.
- MySQL.
- Maven.
- IDE de sua preferência (IntelliJ IDEA ou VS Code).

### 2. Configurar o banco de dados

Execute o script `financias.sql` no MySQL para criar o banco de dados e suas tabelas.

### 3. Configurar as credenciais

Configure as variáveis de conexão com o banco de dados e a chave JWT no arquivo local `secrets.properties`, utilizando suas próprias credenciais.

### 4. Executar a aplicação

Entre na pasta do projeto e execute:

```bash
./mvnw spring-boot:run
```

No Windows:

```bash
mvnw.cmd spring-boot:run
```

A API estará disponível em:

```text
http://localhost:7777
```

## 👩‍💻 Desenvolvedoras

- Andressa Xavier
- Ana Clara Chagas

---

Projeto acadêmico desenvolvido no curso de Análise e Desenvolvimento de Sistemas — Senac.

