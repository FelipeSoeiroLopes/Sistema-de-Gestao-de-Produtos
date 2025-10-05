# Diagrama de Classes - Sistema de Gestão de Produtos

## Diagrama UML das Classes

```mermaid
classDiagram
    class Produtos {
        -int id
        -String nome
        -String descricao
        -double preco
        -String categoria
        -String marca
        -String codigoBarras
        -double peso
        -String dimensoes
        -String fornecedor
        -LocalDate dataValidade
        -String status
        -int estoqueMinimo
        -int quantidadeEstoque
        -LocalDate dataCadastro
        
        +Produtos()
        +Produtos(nome, descricao, preco, categoria, marca, codigoBarras, peso, dimensoes, fornecedor, dataValidade, estoqueMinimo, quantidadeEstoque)
        
        +getId() int
        +setId(id) void
        +getNome() String
        +setNome(nome) void
        +getDescricao() String
        +setDescricao(descricao) void
        +getPreco() double
        +setPreco(preco) void
        +getCategoria() String
        +setCategoria(categoria) void
        +getMarca() String
        +setMarca(marca) void
        +getCodigoBarras() String
        +setCodigoBarras(codigoBarras) void
        +getPeso() double
        +setPeso(peso) void
        +getDimensoes() String
        +setDimensoes(dimensoes) void
        +getFornecedor() String
        +setFornecedor(fornecedor) void
        +getDataValidade() LocalDate
        +setDataValidade(dataValidade) void
        +getStatus() String
        +setStatus(status) void
        +getEstoqueMinimo() int
        +setEstoqueMinimo(estoqueMinimo) void
        +getQuantidadeEstoque() int
        +setQuantidadeEstoque(quantidadeEstoque) void
        +getDataCadastro() LocalDate
        +setDataCadastro(dataCadastro) void
        
        +getValor() float
        +setValor(valor) void
        +getQtd() int
        +setQtd(qtd) void
        +toString() String
    }

    class ProdutoDAO {
        +cadastrar(prod) boolean
        +consultarGeral() List~Produtos~
        +consultarPorId(id) Produtos
        +consultarPorNome(nome) List~Produtos~
        +consultarPorCategoria(categoria) List~Produtos~
        +atualizar(prod) boolean
        +excluir(id) boolean
        -criarProdutoDoResultSet(rs) Produtos
        
        +cadastrar(prod, compatibilidade) boolean
        +consultar_geral() List~Produtos~
        +consultar_id(p_prod) Produtos
        +consultar_nome(p_prod) Produtos
    }

    class ConectaBanco {
        +conectar()$ Connection
    }

    class JSP_Pages {
        <<interface>>
        +cadastrar.jsp
        +listar.jsp
        +editar.jsp
        +detalhes.jsp
        +buscar.jsp
        +prod_cad.jsp
    }

    class HTML_Pages {
        <<interface>>
        +index.html
        +produtos/index.html
    }

    %% Relacionamentos
    ProdutoDAO --> Produtos : uses
    ProdutoDAO --> ConectaBanco : uses
    JSP_Pages --> ProdutoDAO : uses
    JSP_Pages --> Produtos : uses
    HTML_Pages --> JSP_Pages : links to

    %% Notas
    note for Produtos "Entidade principal do sistema<br/>15+ campos de informação<br/>Construtores e métodos auxiliares"
    note for ProdutoDAO "Padrão DAO (Data Access Object)<br/>Operações CRUD completas<br/>Gerenciamento de recursos"
    note for ConectaBanco "Singleton para conexão<br/>MySQL Database<br/>Configuração centralizada"
```

## Arquitetura do Sistema

```mermaid
graph TB
    subgraph "Camada de Apresentação"
        A[index.html - Página Principal]
        B[cadastrar.jsp - Cadastro]
        C[listar.jsp - Listagem]
        D[editar.jsp - Edição]
        E[detalhes.jsp - Detalhes]
        F[buscar.jsp - Busca]
    end

    subgraph "Camada de Negócio"
        G[ProdutoDAO - Data Access Object]
        H[Produtos - Entidade]
    end

    subgraph "Camada de Dados"
        I[ConectaBanco - Conexão]
        J[(MySQL Database)]
    end

    A --> B
    A --> C
    A --> F
    B --> G
    C --> G
    D --> G
    E --> G
    F --> G
    G --> H
    G --> I
    I --> J

    style A fill:#e1f5fe
    style B fill:#e8f5e8
    style C fill:#e8f5e8
    style D fill:#e8f5e8
    style E fill:#e8f5e8
    style F fill:#e8f5e8
    style G fill:#fff3e0
    style H fill:#f3e5f5
    style I fill:#fce4ec
    style J fill:#e0f2f1
```

## Fluxo de Dados CRUD

```mermaid
sequenceDiagram
    participant U as Usuário
    participant JSP as JSP Page
    participant DAO as ProdutoDAO
    participant DB as ConectaBanco
    participant MySQL as MySQL Database

    Note over U,MySQL: Operação CREATE
    U->>JSP: Preenche formulário
    JSP->>DAO: cadastrar(produto)
    DAO->>DB: conectar()
    DB->>MySQL: INSERT INTO produtos
    MySQL-->>DB: Resultado
    DB-->>DAO: Connection
    DAO-->>JSP: boolean (sucesso/erro)
    JSP-->>U: Feedback visual

    Note over U,MySQL: Operação READ
    U->>JSP: Solicita listagem
    JSP->>DAO: consultarGeral()
    DAO->>DB: conectar()
    DB->>MySQL: SELECT * FROM produtos
    MySQL-->>DB: ResultSet
    DB-->>DAO: Connection
    DAO-->>JSP: List<Produtos>
    JSP-->>U: Tabela de produtos

    Note over U,MySQL: Operação UPDATE
    U->>JSP: Edita produto
    JSP->>DAO: atualizar(produto)
    DAO->>DB: conectar()
    DB->>MySQL: UPDATE produtos SET...
    MySQL-->>DB: Resultado
    DB-->>DAO: Connection
    DAO-->>JSP: boolean (sucesso/erro)
    JSP-->>U: Feedback visual

    Note over U,MySQL: Operação DELETE
    U->>JSP: Confirma exclusão
    JSP->>DAO: excluir(id)
    DAO->>DB: conectar()
    DB->>MySQL: DELETE FROM produtos
    MySQL-->>DB: Resultado
    DB-->>DAO: Connection
    DAO-->>JSP: boolean (sucesso/erro)
    JSP-->>U: Feedback visual
```

## Estrutura de Pacotes

```
src/java/
├── Config/
│   └── ConectaBanco.java
├── model/
│   ├── Produtos.java
│   └── DAO/
│       └── ProdutoDAO.java
└── web/
    ├── index.html
    └── produtos/
        ├── cadastrar.jsp
        ├── listar.jsp
        ├── editar.jsp
        ├── detalhes.jsp
        ├── buscar.jsp
        └── prod_cad.jsp
```

## Características Técnicas

### Classe Produtos
- **15+ atributos** para informações completas do produto
- **Construtores** padrão e parametrizado
- **Getters/Setters** para todos os atributos
- **Métodos auxiliares** para compatibilidade
- **toString()** para representação textual

### Classe ProdutoDAO
- **Padrão DAO** (Data Access Object)
- **Operações CRUD** completas
- **PreparedStatement** para segurança
- **Gerenciamento de recursos** com try-finally
- **Métodos de compatibilidade** com código antigo

### Classe ConectaBanco
- **Singleton** para conexão
- **Configuração centralizada** do banco
- **Tratamento de exceções** SQL
- **Driver MySQL** configurado

### Páginas JSP
- **Interface moderna** com Bootstrap 5
- **Validação em tempo real** JavaScript
- **Design responsivo** para mobile
- **Feedback visual** para todas as operações
- **Navegação intuitiva** entre páginas

## Tecnologias Utilizadas

- **Backend**: Java 24, JSP, Servlet
- **Frontend**: HTML5, CSS3, JavaScript, Bootstrap 5
- **Banco de Dados**: MySQL
- **Padrões**: DAO, MVC
- **Ícones**: Font Awesome 6
- **Tabelas**: DataTables

---

**Desenvolvido por**: Felipe Soeiro Lopes  
**Data**: 04/10/2025  
**Versão**: Java 24
