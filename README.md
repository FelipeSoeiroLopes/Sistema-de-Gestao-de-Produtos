<div align="center">
  <img src="https://img.shields.io/badge/Java-24-orange?style=for-the-badge&logo=openjdk&logoColor=white" alt="Java 24"/>
  <h1><strong>Sistema de Gestão de Produtos</strong></h1>
  <p>Um sistema completo de gestão de produtos desenvolvido em Java 24 com interface web moderna, responsiva e funcionalidades avançadas de CRUD.</p>
  
  <p>
    <img src="https://img.shields.io/badge/Status-Concluído-green?style=for-the-badge&logo=check-circle&logoColor=white"/>
    <img src="https://img.shields.io/badge/Java-24-orange?style=for-the-badge&logo=openjdk&logoColor=white"/>
    <img src="https://img.shields.io/badge/MySQL-Database-blue?style=for-the-badge&logo=mysql&logoColor=white"/>
    <img src="https://img.shields.io/badge/Bootstrap-5-purple?style=for-the-badge&logo=bootstrap&logoColor=white"/>
    <img src="https://img.shields.io/badge/JSP-Server-red?style=for-the-badge&logo=java&logoColor=white"/>
  </p>
  
  <p>
    <img src="https://img.shields.io/badge/CRUD-Complete-brightgreen?style=for-the-badge&logo=code&logoColor=white"/>
    <img src="https://img.shields.io/badge/Responsive-Design-blue?style=for-the-badge&logo=css3&logoColor=white"/>
    <img src="https://img.shields.io/badge/Security-SQL%20Injection%20Protected-red?style=for-the-badge&logo=shield&logoColor=white"/>
  </p>
</div>

---

## 🚀 Sobre o Projeto

O **Sistema de Gestão de Produtos** é uma aplicação web robusta e moderna para gestão completa de produtos. Desenvolvido com Java 24 e tecnologias web atuais, oferece uma experiência de usuário fluida e intuitiva para empresas que precisam gerenciar seu inventário de forma eficiente.

### ✨ Principais Características

- **📦 Gestão Completa**: 15+ campos de informação detalhada para cada produto
- **🎨 Interface Moderna**: Design responsivo com Bootstrap 5 e animações CSS
- **⚡ CRUD Completo**: Operações de Criar, Ler, Atualizar e Deletar produtos
- **🔍 Busca Inteligente**: Sistema de busca avançada com múltiplos filtros
- **✅ Validação em Tempo Real**: Validação de dados instantânea nos formulários
- **📱 Totalmente Responsivo**: Funciona perfeitamente em desktop, tablet e mobile
- **🛡️ Segurança**: Proteção contra SQL Injection com PreparedStatement

## 📋 Estrutura Completa do Produto

Cada produto no sistema possui uma estrutura rica e detalhada com **15 campos essenciais**:

| Campo | Tipo | Descrição |
|-------|------|-----------|
| 🆔 **ID** | Integer | Identificador único automático |
| 📝 **Nome** | String | Nome do produto |
| 📄 **Descrição** | Text | Descrição detalhada do produto |
| 💰 **Preço** | Double | Preço unitário em reais |
| 🏷️ **Categoria** | String | Categoria do produto |
| 🏢 **Marca** | String | Marca/fabricante |
| 📊 **Código de Barras** | String | Código de barras único |
| ⚖️ **Peso** | Double | Peso em quilogramas |
| 📏 **Dimensões** | String | Dimensões físicas (LxAxP) |
| 🚚 **Fornecedor** | String | Nome do fornecedor |
| 📅 **Data de Validade** | Date | Data de validade (opcional) |
| 🔄 **Status** | String | Ativo/Inativo/Descontinuado |
| ⚠️ **Estoque Mínimo** | Integer | Quantidade mínima em estoque |
| 📦 **Quantidade em Estoque** | Integer | Quantidade atual disponível |
| 📅 **Data de Cadastro** | Date | Data de cadastro automática |

## 🛠️ Stack Tecnológica

### Backend
- **☕ Java 24** - Linguagem principal com recursos modernos
- **🌐 JSP (JavaServer Pages)** - Geração dinâmica de páginas web
- **🔧 Servlet** - Processamento de requisições HTTP
- **🗄️ MySQL** - Banco de dados relacional robusto
- **🔌 JDBC** - Conectividade com banco de dados

### Frontend
- **📄 HTML5** - Estrutura semântica moderna
- **🎨 CSS3** - Estilização avançada com animações
- **⚡ JavaScript ES6+** - Interatividade e validações
- **🎯 Bootstrap 5** - Framework CSS responsivo
- **🎭 Font Awesome 6** - Ícones profissionais
- **📊 DataTables** - Tabelas interativas e avançadas

### Ferramentas de Desenvolvimento
- **🏗️ Apache Ant** - Sistema de build
- **🌐 Servidor Web** - Tomcat/GlassFish
- **📦 MySQL Connector** - Driver JDBC para MySQL

## 📊 Diagramas e Documentação Técnica

### 🏗️ Diagrama de Classes
O sistema possui uma arquitetura bem estruturada seguindo o padrão MVC (Model-View-Controller):

```
📊 Estrutura das Classes
├── 📦 Model (Entidades)
│   └── Produtos.java              # Entidade principal com 15 campos
├── 🔧 DAO (Data Access Object)
│   └── ProdutoDAO.java           # Operações CRUD no banco
├── 🌐 View (Interface)
│   ├── JSP Pages                 # Páginas web dinâmicas
│   └── HTML/CSS/JS              # Frontend responsivo
└── ⚙️ Config (Configuração)
    └── ConectaBanco.java        # Gerenciamento de conexão
```

### 📋 Diagrama de Funcionalidades
```
🔄 Fluxo CRUD Completo
├── ➕ CREATE: Cadastrar produto
├── 📖 READ: Listar e visualizar produtos
├── ✏️ UPDATE: Editar dados existentes
└── 🗑️ DELETE: Excluir produtos
```

> **📄 Documentação Completa:** Consulte o arquivo `diagrams/diagrama_classes.md` para detalhes técnicos completos sobre a arquitetura do sistema.

## 📁 Arquitetura do Projeto

```
Sistema de Gestão de Produtos/
├── 📂 src/java/                       # Código fonte Java
│   ├── 🔧 Config/
│   │   └── ConectaBanco.java          # Gerenciamento de conexão DB
│   └── 📦 model/
│       ├── Produtos.java              # Entidade principal (POJO)
│       └── 📂 DAO/
│           └── ProdutoDAO.java        # Acesso a dados (CRUD)
├── 🌐 web/                            # Interface web
│   ├── index.html                     # Dashboard principal
│   └── 📂 produtos/
│       ├── cadastrar.jsp             # ✨ Cadastro de produtos
│       ├── listar.jsp                # 📋 Listagem com DataTables
│       ├── editar.jsp                # ✏️ Edição de produtos
│       ├── detalhes.jsp              # 👁️ Visualização detalhada
│       └── buscar.jsp                # 🔍 Busca avançada
├── 🗄️ database/                       # Scripts do banco de dados
│   └── script_criar_tabela.sql        # Script de criação do DB
├── 📊 diagrams/                       # Diagramas e documentação técnica
│   └── diagrama_classes.md            # Diagrama de classes do sistema
├── 📸 imagens/                        # Screenshots do sistema
│   ├── TELA-1.png                    # Página principal (Dashboard)
│   ├── TELA-2.png                    # Área de cadastro de novo produto
│   ├── TELA-3.png                    # Cadastrando um produto
│   ├── TELA-4.png                    # Produto cadastrado com sucesso
│   ├── TELA-5.png                    # Visualização de todos os produtos
│   ├── TELA-6.png                    # Visualização de um só produto
│   ├── TELA-7.png                    # Editando um produto
│   ├── TELA-8.png                    # Excluindo um produto
│   ├── TELA-9.png                    # Pesquisa geral de produtos
│   ├── TELA ANTES DA EXCLUSÃO...png   # Antes da exclusão
│   └── TELA APOS EXCLUSÃO...png       # Após a exclusão
├── 📋 build.xml                      # Configuração do build (Ant)
├── 📖 README.md                      # Documentação do projeto
└── 📂 nbproject/                     # Configurações do NetBeans
```

## 🚀 Guia de Instalação e Execução

### 📋 Pré-requisitos

- **☕ Java 24** ou superior
- **🗄️ MySQL 8.0** ou superior
- **🌐 Servidor Web** (Tomcat 9+, GlassFish, etc.)
- **🔧 IDE** (NetBeans, IntelliJ IDEA, Eclipse)

### 🗄️ 1. Configuração do Banco de Dados

#### 📋 Passo a Passo:

1. **Criar o banco de dados:**
```sql
CREATE DATABASE empresas;
```

2. **Executar o script de criação:**
```bash
# Navegue até a pasta database/
cd database/

# Execute o script no MySQL
mysql -u root -p empresas < script_criar_tabela.sql
```

3. **Verificar a estrutura criada:**
```sql
USE empresas;
SHOW TABLES;
DESCRIBE produtos;
```

#### 📄 Conteúdo do Script (`database/script_criar_tabela.sql`):
- ✅ Criação da tabela `produtos` com todos os campos
- ✅ Definição de chaves primárias e índices
- ✅ Configuração de tipos de dados apropriados
- ✅ Comentários explicativos para cada campo

### ⚙️ 2. Configuração da Conexão

Edite o arquivo `ConectaBanco.java` se necessário:

```java
String url = "jdbc:mysql://localhost:3306/empresas";
String user = "root";
String password = "sua_senha";
```

### 🌐 3. Deploy no Servidor

1. **Importe o projeto** na sua IDE
2. **Configure o servidor web** (Tomcat/GlassFish)
3. **Faça o deploy** do projeto
4. **Inicie o servidor**

### 🎯 4. Acessando a Aplicação

| Funcionalidade | URL |
|----------------|-----|
| 🏠 **Dashboard** | `http://localhost:8080/WebAppProdutos/` |
| ➕ **Cadastrar** | `http://localhost:8080/WebAppProdutos/produtos/cadastrar.jsp` |
| 📋 **Listar** | `http://localhost:8080/WebAppProdutos/produtos/listar.jsp` |
| ✏️ **Editar** | `http://localhost:8080/WebAppProdutos/produtos/editar.jsp` |
| 👁️ **Detalhes** | `http://localhost:8080/WebAppProdutos/produtos/detalhes.jsp` |
| 🔍 **Buscar** | `http://localhost:8080/WebAppProdutos/produtos/buscar.jsp` |

## 📸 Screenshots e Demonstrações

### 🖼️ Galeria de Imagens do Sistema

> **📝 Nota sobre as Imagens:** As imagens abaixo mostram as principais telas do sistema em funcionamento. Para uma experiência completa, execute o projeto localmente seguindo o guia de instalação.

#### 🏠 TELA 1 - Página Principal
![Página Principal](imagens/TELA-1.png)
- **🏠 Dashboard Principal**: Interface inicial do sistema
- **🎨 Design Moderno**: Layout com gradientes e cores profissionais
- **🧭 Menu de Navegação**: Acesso a todas as funcionalidades
- **📊 Cards Informativos**: Estatísticas e resumos do sistema

#### ➕ TELA 2 - Área de Cadastro de Novo Produto
![Área de Cadastro](imagens/TELA-2.png)
- **📝 Formulário de Cadastro**: Interface para adicionar novos produtos
- **📋 Campos Organizados**: Todos os 15 campos do produto bem estruturados
- **✅ Validação em Tempo Real**: Feedback instantâneo durante o preenchimento
- **🔒 Campos Obrigatórios**: Indicação clara dos dados necessários

#### ✏️ TELA 3 - Cadastrando um Produto
![Cadastrando Produto](imagens/TELA-3.png)
- **📝 Processo de Cadastro**: Usuário preenchendo os dados do produto
- **🔄 Validação Ativa**: Sistema verificando os dados inseridos
- **📋 Formulário Completo**: Todos os campos sendo preenchidos
- **✨ Interface Intuitiva**: Experiência de usuário fluida

#### ✅ TELA 4 - Produto Cadastrado com Sucesso
![Produto Cadastrado](imagens/TELA-4.png)
- **🎉 Confirmação de Sucesso**: Produto adicionado ao sistema
- **✅ Feedback Positivo**: Mensagem de confirmação clara
- **📊 Dados Salvos**: Informações armazenadas no banco de dados
- **🔄 Próximos Passos**: Opções para continuar o fluxo de trabalho

#### 📋 TELA 5 - Visualização de Todos os Produtos Cadastrados
![Lista de Produtos](imagens/TELA-5.png)
- **📊 Tabela Completa**: Todos os produtos do sistema listados
- **🔍 Busca Integrada**: Pesquisa rápida na própria tabela
- **⚡ Ações CRUD**: Botões para visualizar, editar e excluir cada produto
- **📈 Estatísticas**: Indicadores visuais de status e quantidade

#### 👁️ TELA 6 - Visualização de um Só Produto
![Detalhes do Produto](imagens/TELA-6.png)
- **📄 Visualização Detalhada**: Todos os dados de um produto específico
- **📊 Informações Completas**: Todos os 15 campos exibidos
- **⚡ Ações Disponíveis**: Botões para editar, excluir ou voltar
- **🎨 Layout Organizado**: Design limpo e profissional

#### ✏️ TELA 7 - Editando um Produto
![Editando Produto](imagens/TELA-7.png)
- **📝 Formulário de Edição**: Dados pré-preenchidos para modificação
- **🔄 Atualização em Tempo Real**: Validação durante a edição
- **💾 Salvamento**: Botões para confirmar ou cancelar alterações
- **✅ Validação**: Verificação de dados antes do salvamento

#### 🗑️ TELA 8 - Excluindo um Produto
![Exclusão de Produto](imagens/TELA-8.png)
- **⚠️ Processo de Exclusão**: Interface para remover produto do sistema
- **🔒 Confirmação de Segurança**: Modal de confirmação para evitar exclusões acidentais
- **🗑️ Ação Destrutiva**: Remoção permanente dos dados
- **✨ Feedback Visual**: Confirmação clara da ação realizada

#### 🔍 TELA 9 - Pesquisa Geral de Produtos
![Pesquisa Geral](imagens/TELA-9.png)
- **🔍 Sistema de Busca Avançada**: Múltiplos filtros de pesquisa
- **🎯 Busca Inteligente**: Pesquisa por nome, categoria, marca, etc.
- **🔄 Resultados Dinâmicos**: Atualização em tempo real dos resultados
- **📊 Filtros Disponíveis**: Opções para refinar a busca

#### 🗑️ Processo de Exclusão - Antes e Depois
![Antes da Exclusão](imagens/TELA%20ANTES%20DA%20EXCLUSÃO%20DA%20PLACA%20DE%20VIDEO.png)
- **📋 Lista Original**: Produtos antes da exclusão
- **⚠️ Produto Selecionado**: Item marcado para remoção
- **🔍 Contexto Visual**: Situação antes da ação

![Após a Exclusão](imagens/TELA%20APOS%20EXCLUSÃO%20DA%20PLACA%20DE%20VIDEO.png)
- **✅ Exclusão Confirmada**: Produto removido com sucesso
- **🔄 Lista Atualizada**: Tabela sem o produto excluído
- **📊 Estatísticas Atualizadas**: Contadores ajustados automaticamente

### 🎥 Demonstração das Funcionalidades

| Funcionalidade | Imagem | Descrição | Características |
|----------------|--------|-----------|-----------------|
| 🏠 **Página Principal** | TELA-1.png | Dashboard inicial do sistema | Design moderno, navegação, estatísticas |
| ➕ **Área de Cadastro** | TELA-2.png | Interface para novo produto | Formulário completo, validação |
| ✏️ **Processo de Cadastro** | TELA-3.png | Usuário preenchendo dados | Validação ativa, interface intuitiva |
| ✅ **Confirmação de Sucesso** | TELA-4.png | Produto cadastrado com sucesso | Feedback positivo, próximos passos |
| 📋 **Lista de Produtos** | TELA-5.png | Todos os produtos cadastrados | Tabela completa, ações CRUD |
| 👁️ **Detalhes do Produto** | TELA-6.png | Visualização de um produto | Informações completas, ações |
| ✏️ **Edição de Produto** | TELA-7.png | Modificando dados existentes | Formulário pré-preenchido, validação |
| 🗑️ **Exclusão de Produto** | TELA-8.png | Removendo produto do sistema | Confirmação de segurança |
| 🔍 **Pesquisa Geral** | TELA-9.png | Sistema de busca avançada | Múltiplos filtros, resultados dinâmicos |
| 🗑️ **Processo de Exclusão** | ANTES/APÓS | Demonstração completa | Confirmação visual, atualização |

## 🎨 Funcionalidades Detalhadas

### 🏠 Dashboard Principal
- **🎨 Interface Moderna**: Design com gradientes e animações CSS
- **📊 Cards Informativos**: Estatísticas visuais do sistema
- **🧭 Navegação Intuitiva**: Menu responsivo e acessível
- **📱 Design Responsivo**: Adaptação perfeita para todos os dispositivos

### ➕ Cadastro de Produtos
- **✅ Validação em Tempo Real**: Feedback instantâneo nos formulários
- **📋 Campos Organizados**: Interface dividida em seções lógicas
- **🔒 Validação Robusta**: Verificação de dados obrigatórios e formatos
- **✨ Feedback Visual**: Notificações de sucesso e erro elegantes

### 📋 Listagem de Produtos
- **📊 DataTables Avançado**: Tabela interativa com filtros e ordenação
- **📈 Estatísticas do Estoque**: Indicadores visuais de status
- **⚡ Ações CRUD**: Botões de ação para cada produto
- **🔍 Busca Integrada**: Pesquisa rápida na própria tabela

### ✏️ Edição de Produtos
- **📝 Formulário Pré-preenchido**: Dados carregados automaticamente
- **✅ Validação Completa**: Mesma validação do cadastro
- **🔄 Atualização em Tempo Real**: Sincronização imediata com o banco
- **🧭 Navegação Intuitiva**: Fluxo de trabalho otimizado

### 👁️ Detalhes do Produto
- **📄 Visualização Completa**: Todos os campos organizados visualmente
- **📊 Estatísticas Visuais**: Gráficos e indicadores de status
- **⚡ Ações Rápidas**: Botões para editar, excluir ou voltar
- **🎨 Design Organizado**: Layout limpo e profissional

### 🔍 Busca Avançada
- **🎯 Múltiplos Filtros**: Busca por nome, categoria, marca, etc.
- **⚡ Busca Rápida**: Filtros por categoria com um clique
- **🔄 Resultados em Tempo Real**: Atualização dinâmica dos resultados
- **🎨 Interface Intuitiva**: Design limpo e fácil de usar

## ⚙️ Configurações e Personalização

### 🗄️ Configuração do Banco de Dados

```java
// Arquivo: ConectaBanco.java
public class ConectaBanco {
    private static final String URL = "jdbc:mysql://localhost:3306/empresas";
    private static final String USER = "root";
    private static final String PASSWORD = "sua_senha_aqui";
    
    public static Connection conectar() throws ClassNotFoundException, SQLException {
        Class.forName("com.mysql.cj.jdbc.Driver");
        return DriverManager.getConnection(URL, USER, PASSWORD);
    }
}
```

### 🏷️ Categorias Pré-configuradas

O sistema vem com as seguintes categorias prontas para uso:

| Categoria | Ícone | Descrição |
|-----------|-------|-----------|
| 📱 **Eletrônicos** | 📱 | Smartphones, computadores, gadgets |
| 👕 **Roupas** | 👕 | Vestuário e acessórios |
| 🏠 **Casa e Jardim** | 🏠 | Móveis, decoração, jardinagem |
| ⚽ **Esportes** | ⚽ | Equipamentos esportivos |
| 📚 **Livros** | 📚 | Livros físicos e digitais |
| 🍎 **Alimentação** | 🍎 | Produtos alimentícios |
| 💊 **Saúde** | 💊 | Medicamentos e suplementos |
| 🚗 **Automotivo** | 🚗 | Peças e acessórios automotivos |
| 📦 **Outros** | 📦 | Categoria genérica |

## 📱 Design Responsivo

O sistema foi desenvolvido com **Mobile First** e funciona perfeitamente em:

| Dispositivo | Resolução | Características |
|-------------|-----------|-----------------|
| 📱 **Mobile** | < 768px | Menu hambúrguer, layout vertical |
| 📱 **Tablet** | 768px - 1024px | Layout híbrido, navegação otimizada |
| 💻 **Desktop** | > 1024px | Layout completo, todas as funcionalidades |

## 🎯 Recursos Avançados

### ⚡ Performance e Otimização
- **🚀 Consultas Otimizadas**: PreparedStatement para máxima performance
- **📊 Paginação Inteligente**: DataTables com carregamento sob demanda
- **🔄 Cache de Conexões**: Pool de conexões para melhor performance
- **📱 Interface Responsiva**: Carregamento otimizado para mobile

### 🛡️ Segurança e Validação
- **🔒 SQL Injection Protection**: PreparedStatement em todas as consultas
- **✅ Validação Dupla**: Frontend e backend para máxima segurança
- **🚨 Tratamento de Erros**: Sistema robusto de tratamento de exceções
- **🧹 Sanitização**: Limpeza automática de inputs maliciosos

### 📊 Estatísticas e Relatórios
- **📈 Dashboard Dinâmico**: Estatísticas em tempo real
- **📦 Controle de Estoque**: Alertas de estoque baixo
- **💰 Valor Total**: Cálculo automático do valor do inventário
- **📅 Relatórios Temporais**: Análise por período

## 🔄 Operações CRUD Completas

### ➕ CREATE (Criar)
```java
// Exemplo de uso
ProdutoDAO dao = new ProdutoDAO();
Produtos produto = new Produtos("Nome", "Descrição", 99.90, "Categoria", ...);
boolean sucesso = dao.cadastrar(produto);
```

### 📖 READ (Ler)
```java
// Buscar todos os produtos
List<Produtos> produtos = dao.consultarGeral();

// Buscar por ID
Produtos produto = dao.consultarPorId(1);

// Buscar por nome
List<Produtos> resultados = dao.consultarPorNome("smartphone");
```

### ✏️ UPDATE (Atualizar)
```java
// Atualizar produto existente
produto.setPreco(149.90);
boolean sucesso = dao.atualizar(produto);
```

### 🗑️ DELETE (Deletar)
```java
// Excluir produto
boolean sucesso = dao.excluir(produto.getId());
```

## 🎨 Design System

### 🎨 Paleta de Cores
- **Primária**: Gradientes azul/roxo modernos
- **Secundária**: Tons de cinza elegantes
- **Sucesso**: Verde vibrante para confirmações
- **Erro**: Vermelho suave para alertas
- **Aviso**: Amarelo dourado para atenção

### 🔤 Tipografia
- **Fonte Principal**: Segoe UI (Windows), San Francisco (Mac)
- **Tamanhos**: Escala modular responsiva
- **Pesos**: Regular, Medium, Bold

### 🎭 Animações
- **Transições**: Suaves e naturais (300ms)
- **Hover Effects**: Feedback visual imediato
- **Loading States**: Indicadores de carregamento elegantes

## ❓ FAQ - Perguntas Frequentes

### 🤔 Dúvidas Comuns

<details>
<summary><strong>❓ Qual versão do Java é necessária?</strong></summary>

**Resposta:** O projeto foi desenvolvido com Java 24, mas funciona com Java 11 ou superior. Recomendamos Java 17+ para melhor performance.
</details>

<details>
<summary><strong>❓ Posso usar outro banco de dados além do MySQL?</strong></summary>

**Resposta:** Sim! O sistema usa JDBC padrão. Você pode adaptar facilmente para PostgreSQL, Oracle ou SQL Server modificando o driver e a string de conexão.
</details>

<details>
<summary><strong>❓ Como personalizar as categorias de produtos?</strong></summary>

**Resposta:** As categorias estão definidas nos arquivos JSP. Você pode adicionar novas categorias editando os elementos `<option>` nos formulários.
</details>

<details>
<summary><strong>❓ O sistema funciona em produção?</strong></summary>

**Resposta:** O sistema foi desenvolvido para fins educacionais, mas pode ser adaptado para produção com melhorias de segurança e performance.
</details>

<details>
<summary><strong>❓ Como adicionar novos campos ao produto?</strong></summary>

**Resposta:** 1) Adicione o campo na classe `Produtos.java`, 2) Atualize o `ProdutoDAO.java`, 3) Modifique os arquivos JSP, 4) Execute um ALTER TABLE no banco.
</details>

## 📝 Licença

Este projeto foi desenvolvido para fins **educacionais** e demonstração de tecnologias Java modernas. 

## 👨‍💻 Desenvolvido por

<div align="center">
  <img src="https://img.shields.io/badge/Desenvolvedor-Felipe%20Soeiro%20Lopes-blue?style=for-the-badge&logo=github&logoColor=white" alt="Desenvolvedor"/>
  <p><strong>Desenvolvido em:</strong> 04/10/2025</p>
  
  <p>
    <a href="https://www.linkedin.com/in/felipesoeirolopes/" target="_blank">
      <img src="https://img.shields.io/badge/LinkedIn-0077B5?style=for-the-badge&logo=linkedin&logoColor=white" alt="LinkedIn"/>
    </a>
    <a href="https://github.com/FelipeSoeiroLopes" target="_blank">
      <img src="https://img.shields.io/badge/GitHub-181717?style=for-the-badge&logo=github&logoColor=white" alt="GitHub"/>
    </a>
  </p>
</div>

---

## 🎯 Objetivo do Projeto

Este sistema foi desenvolvido para demonstrar as capacidades do **Java 24** em conjunto com tecnologias web modernas, criando uma aplicação **CRUD completa e funcional** que pode ser utilizada como base para projetos reais de gestão de produtos.

### 🏆 Destaques Técnicos

- ✅ **Java 24** com recursos modernos
- ✅ **Arquitetura MVC** bem estruturada
- ✅ **Interface responsiva** com Bootstrap 5
- ✅ **Segurança robusta** contra SQL Injection
- ✅ **Validação completa** frontend e backend
- ✅ **Design moderno** e profissional

---

<div align="center">
  <h3>📊 Estatísticas do Projeto</h3>
  
  <p>
    <img src="https://img.shields.io/badge/Linhas%20de%20Código-1000%2B-blue?style=for-the-badge&logo=code&logoColor=white"/>
    <img src="https://img.shields.io/badge/Arquivos-JSP%20%2B%20Java-green?style=for-the-badge&logo=java&logoColor=white"/>
    <img src="https://img.shields.io/badge/Funcionalidades-CRUD%20Completo-orange?style=for-the-badge&logo=check&logoColor=white"/>
  </p>
  
  <h3>🙏 Agradecimentos</h3>
  
  <p>Obrigado por visitar este projeto! Se ele foi útil para você, considere dar uma ⭐ no repositório.</p>
  
  <p>
    <strong>⚠️ Nota Importante:</strong><br>
    Certifique-se de ter o <strong>Java 24</strong>, um servidor web (<strong>Tomcat/GlassFish</strong>) e <strong>MySQL</strong> configurados antes de executar o projeto.
  </p>
  
  <p><em>Feito com ❤️ e muito ☕ por Felipe Soeiro Lopes</em></p>
  
  <p>
    <a href="https://www.linkedin.com/in/felipesoeirolopes/" target="_blank">
      <img src="https://img.shields.io/badge/LinkedIn-0077B5?style=for-the-badge&logo=linkedin&logoColor=white" alt="LinkedIn"/>
    </a>
    <a href="https://github.com/FelipeSoeiroLopes" target="_blank">
      <img src="https://img.shields.io/badge/GitHub-181717?style=for-the-badge&logo=github&logoColor=white" alt="GitHub"/>
    </a>
  </p>
</div>
