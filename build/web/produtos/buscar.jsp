<%-- 
    Document   : Buscar Produtos
    Created on : 04/10/2025
    Author     : Felipe Soeiro Lopes
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="model.Produtos"%>
<%@page import="model.DAO.ProdutoDAO"%>
<%@page import="java.util.List"%>
<%@page import="java.text.DecimalFormat"%>

<!DOCTYPE html>
<html lang="pt-BR">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Buscar Produtos - Sistema de Gestão</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">
    <style>
        :root {
            --primary-color: #2c3e50;
            --secondary-color: #3498db;
            --success-color: #27ae60;
            --warning-color: #f39c12;
            --danger-color: #e74c3c;
        }
        
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            min-height: 100vh;
            padding-top: 80px;
        }
        
        .navbar {
            background: rgba(44, 62, 80, 0.95) !important;
            backdrop-filter: blur(10px);
            box-shadow: 0 2px 20px rgba(0,0,0,0.1);
        }
        
        .container-custom {
            background: white;
            border-radius: 20px;
            padding: 2rem;
            margin: 2rem 0;
            box-shadow: 0 20px 40px rgba(0,0,0,0.1);
        }
        
        .page-title {
            color: var(--primary-color);
            font-weight: 700;
            margin-bottom: 2rem;
            text-align: center;
        }
        
        .btn-custom {
            padding: 10px 25px;
            border-radius: 25px;
            font-weight: 600;
            text-transform: uppercase;
            letter-spacing: 0.5px;
            transition: all 0.3s ease;
            border: none;
            margin: 0.3rem;
        }
        
        .btn-primary-custom {
            background: linear-gradient(45deg, var(--secondary-color), #5dade2);
            color: white;
        }
        
        .btn-primary-custom:hover {
            background: linear-gradient(45deg, #2980b9, var(--secondary-color));
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(52, 152, 219, 0.4);
        }
        
        .btn-success-custom {
            background: linear-gradient(45deg, var(--success-color), #58d68d);
            color: white;
        }
        
        .btn-success-custom:hover {
            background: linear-gradient(45deg, #229954, var(--success-color));
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(39, 174, 96, 0.4);
        }
        
        .btn-secondary-custom {
            background: linear-gradient(45deg, #6c757d, #adb5bd);
            color: white;
        }
        
        .btn-secondary-custom:hover {
            background: linear-gradient(45deg, #5a6268, #6c757d);
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(108, 117, 125, 0.4);
        }
        
        .search-form {
            background: #f8f9fa;
            border-radius: 15px;
            padding: 2rem;
            margin-bottom: 2rem;
        }
        
        .form-group {
            margin-bottom: 1.5rem;
        }
        
        .form-label {
            font-weight: 600;
            color: var(--primary-color);
            margin-bottom: 0.5rem;
        }
        
        .form-control {
            border-radius: 10px;
            border: 2px solid #e9ecef;
            padding: 12px 15px;
            transition: all 0.3s ease;
        }
        
        .form-control:focus {
            border-color: var(--secondary-color);
            box-shadow: 0 0 0 0.2rem rgba(52, 152, 219, 0.25);
        }
        
        .search-section {
            background: #f8f9fa;
            border-radius: 15px;
            padding: 1.5rem;
            margin: 1rem 0;
        }
        
        .section-title {
            color: var(--primary-color);
            font-weight: 600;
            margin-bottom: 1rem;
            border-bottom: 2px solid var(--secondary-color);
            padding-bottom: 0.5rem;
        }
        
        .table-custom {
            border-radius: 15px;
            overflow: hidden;
            box-shadow: 0 5px 15px rgba(0,0,0,0.1);
        }
        
        .table-custom thead th {
            background: linear-gradient(45deg, var(--primary-color), #34495e);
            color: white;
            border: none;
            font-weight: 600;
            text-transform: uppercase;
            letter-spacing: 0.5px;
        }
        
        .table-custom tbody tr {
            transition: all 0.3s ease;
        }
        
        .table-custom tbody tr:hover {
            background-color: #f8f9fa;
            transform: scale(1.01);
        }
        
        .status-badge {
            padding: 4px 12px;
            border-radius: 20px;
            font-size: 0.8rem;
            font-weight: 600;
            text-transform: uppercase;
        }
        
        .status-ativo {
            background-color: #d4edda;
            color: #155724;
        }
        
        .status-inativo {
            background-color: #f8d7da;
            color: #721c24;
        }
        
        .status-descontinuado {
            background-color: #fff3cd;
            color: #856404;
        }
        
        .stock-low {
            color: var(--danger-color);
            font-weight: bold;
        }
        
        .stock-ok {
            color: var(--success-color);
        }
        
        .actions-column {
            white-space: nowrap;
        }
        
        .alert-custom {
            border-radius: 15px;
            border: none;
            padding: 1rem 1.5rem;
            margin: 1rem 0;
        }
        
        .search-results {
            margin-top: 2rem;
        }
        
        .no-results {
            text-align: center;
            padding: 3rem;
            color: #6c757d;
        }
        
        .quick-search {
            background: linear-gradient(45deg, var(--secondary-color), #5dade2);
            color: white;
            border-radius: 15px;
            padding: 1.5rem;
            margin-bottom: 2rem;
        }
        
        .quick-search h5 {
            margin-bottom: 1rem;
            font-weight: 600;
        }
        
        .quick-search .btn {
            margin: 0.2rem;
            border-radius: 20px;
            font-weight: 600;
        }
        
        @media (max-width: 768px) {
            .container-custom {
                margin: 1rem;
                padding: 1rem;
            }
            
            .search-form {
                padding: 1rem;
            }
            
            .table-responsive {
                font-size: 0.8rem;
            }
            
            .btn-custom {
                padding: 8px 20px;
                font-size: 0.9rem;
            }
        }
    </style>
</head>
<body>
    <!-- Navbar -->
    <nav class="navbar navbar-expand-lg navbar-dark fixed-top">
        <div class="container">
            <a class="navbar-brand" href="../index.html">
                <i class="fas fa-boxes me-2"></i>
                Sistema de Produtos
            </a>
            <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
                <span class="navbar-toggler-icon"></span>
            </button>
            <div class="collapse navbar-collapse" id="navbarNav">
                <ul class="navbar-nav ms-auto">
                    <li class="nav-item">
                        <a class="nav-link" href="../index.html">Início</a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="cadastrar.jsp">Cadastrar</a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="listar.jsp">Listar</a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link active" href="buscar.jsp">Buscar</a>
                    </li>
                </ul>
            </div>
        </div>
    </nav>

    <div class="container">
        <div class="container-custom">
            <h2 class="page-title">
                <i class="fas fa-search me-2"></i>
                Buscar Produtos
            </h2>
            
            <!-- Busca Rápida -->
            <div class="quick-search">
                <h5>
                    <i class="fas fa-bolt me-2"></i>
                    Busca Rápida
                </h5>
                <p class="mb-3">Clique em uma categoria para buscar rapidamente:</p>
                <a href="buscar.jsp?categoria=Eletrônicos" class="btn btn-light">Eletrônicos</a>
                <a href="buscar.jsp?categoria=Roupas" class="btn btn-light">Roupas</a>
                <a href="buscar.jsp?categoria=Casa e Jardim" class="btn btn-light">Casa e Jardim</a>
                <a href="buscar.jsp?categoria=Esportes" class="btn btn-light">Esportes</a>
                <a href="buscar.jsp?categoria=Livros" class="btn btn-light">Livros</a>
                <a href="buscar.jsp?categoria=Alimentação" class="btn btn-light">Alimentação</a>
            </div>
            
            <!-- Formulário de Busca -->
            <div class="search-form">
                <form method="GET" action="buscar.jsp">
                    <div class="row">
                        <div class="col-md-6">
                            <div class="form-group">
                                <label for="nome" class="form-label">
                                    <i class="fas fa-tag me-1"></i>
                                    Nome do Produto
                                </label>
                                <input type="text" class="form-control" id="nome" name="nome" 
                                       value="<%= request.getParameter("nome") != null ? request.getParameter("nome") : "" %>"
                                       placeholder="Digite o nome do produto">
                            </div>
                        </div>
                        <div class="col-md-6">
                            <div class="form-group">
                                <label for="categoria" class="form-label">
                                    <i class="fas fa-folder me-1"></i>
                                    Categoria
                                </label>
                                <select class="form-control" id="categoria" name="categoria">
                                    <option value="">Todas as categorias</option>
                                    <option value="Eletrônicos" <%= "Eletrônicos".equals(request.getParameter("categoria")) ? "selected" : "" %>>Eletrônicos</option>
                                    <option value="Roupas" <%= "Roupas".equals(request.getParameter("categoria")) ? "selected" : "" %>>Roupas</option>
                                    <option value="Casa e Jardim" <%= "Casa e Jardim".equals(request.getParameter("categoria")) ? "selected" : "" %>>Casa e Jardim</option>
                                    <option value="Esportes" <%= "Esportes".equals(request.getParameter("categoria")) ? "selected" : "" %>>Esportes</option>
                                    <option value="Livros" <%= "Livros".equals(request.getParameter("categoria")) ? "selected" : "" %>>Livros</option>
                                    <option value="Alimentação" <%= "Alimentação".equals(request.getParameter("categoria")) ? "selected" : "" %>>Alimentação</option>
                                    <option value="Saúde" <%= "Saúde".equals(request.getParameter("categoria")) ? "selected" : "" %>>Saúde</option>
                                    <option value="Automotivo" <%= "Automotivo".equals(request.getParameter("categoria")) ? "selected" : "" %>>Automotivo</option>
                                    <option value="Outros" <%= "Outros".equals(request.getParameter("categoria")) ? "selected" : "" %>>Outros</option>
                                </select>
                            </div>
                        </div>
                    </div>
                    
                    <div class="row">
                        <div class="col-md-4">
                            <div class="form-group">
                                <label for="marca" class="form-label">
                                    <i class="fas fa-industry me-1"></i>
                                    Marca
                                </label>
                                <input type="text" class="form-control" id="marca" name="marca" 
                                       value="<%= request.getParameter("marca") != null ? request.getParameter("marca") : "" %>"
                                       placeholder="Digite a marca">
                            </div>
                        </div>
                        <div class="col-md-4">
                            <div class="form-group">
                                <label for="status" class="form-label">
                                    <i class="fas fa-toggle-on me-1"></i>
                                    Status
                                </label>
                                <select class="form-control" id="status" name="status">
                                    <option value="">Todos os status</option>
                                    <option value="ATIVO" <%= "ATIVO".equals(request.getParameter("status")) ? "selected" : "" %>>Ativo</option>
                                    <option value="INATIVO" <%= "INATIVO".equals(request.getParameter("status")) ? "selected" : "" %>>Inativo</option>
                                    <option value="DESCONTINUADO" <%= "DESCONTINUADO".equals(request.getParameter("status")) ? "selected" : "" %>>Descontinuado</option>
                                </select>
                            </div>
                        </div>
                        <div class="col-md-4">
                            <div class="form-group">
                                <label for="estoque" class="form-label">
                                    <i class="fas fa-warehouse me-1"></i>
                                    Estoque
                                </label>
                                <select class="form-control" id="estoque" name="estoque">
                                    <option value="">Todos</option>
                                    <option value="baixo" <%= "baixo".equals(request.getParameter("estoque")) ? "selected" : "" %>>Estoque Baixo</option>
                                    <option value="ok" <%= "ok".equals(request.getParameter("estoque")) ? "selected" : "" %>>Estoque OK</option>
                                </select>
                            </div>
                        </div>
                    </div>
                    
                    <div class="text-center">
                        <button type="submit" class="btn btn-primary-custom btn-custom">
                            <i class="fas fa-search me-2"></i>
                            Buscar Produtos
                        </button>
                        <a href="buscar.jsp" class="btn btn-secondary-custom btn-custom">
                            <i class="fas fa-refresh me-2"></i>
                            Limpar Filtros
                        </a>
                        <a href="listar.jsp" class="btn btn-success-custom btn-custom">
                            <i class="fas fa-list me-2"></i>
                            Ver Todos
                        </a>
                    </div>
                </form>
            </div>
            
            <%
                List<Produtos> resultados = null;
                String mensagem = "";
                String tipoMensagem = "";
                boolean temFiltros = false;
                
                // Verificar se há parâmetros de busca
                String nome = request.getParameter("nome");
                String categoria = request.getParameter("categoria");
                String marca = request.getParameter("marca");
                String status = request.getParameter("status");
                String estoque = request.getParameter("estoque");
                
                if (nome != null || categoria != null || marca != null || status != null || estoque != null) {
                    temFiltros = true;
                    
                    try {
                        ProdutoDAO prodDAO = new ProdutoDAO();
                        
                        // Buscar por categoria se especificada
                        if (categoria != null && !categoria.isEmpty()) {
                            resultados = prodDAO.consultarPorCategoria(categoria);
                        } else {
                            // Buscar todos os produtos
                            resultados = prodDAO.consultarGeral();
                        }
                        
                        // Aplicar filtros adicionais
                        if (resultados != null && !resultados.isEmpty()) {
                            java.util.Iterator<Produtos> iterator = resultados.iterator();
                            while (iterator.hasNext()) {
                                Produtos prod = iterator.next();
                                boolean remover = false;
                                
                                // Filtro por nome
                                if (nome != null && !nome.isEmpty()) {
                                    if (prod.getNome() == null || !prod.getNome().toLowerCase().contains(nome.toLowerCase())) {
                                        remover = true;
                                    }
                                }
                                
                                // Filtro por marca
                                if (!remover && marca != null && !marca.isEmpty()) {
                                    if (prod.getMarca() == null || !prod.getMarca().toLowerCase().contains(marca.toLowerCase())) {
                                        remover = true;
                                    }
                                }
                                
                                // Filtro por status
                                if (!remover && status != null && !status.isEmpty()) {
                                    if (!status.equals(prod.getStatus())) {
                                        remover = true;
                                    }
                                }
                                
                                // Filtro por estoque
                                if (!remover && estoque != null && !estoque.isEmpty()) {
                                    if ("baixo".equals(estoque) && prod.getQuantidadeEstoque() > prod.getEstoqueMinimo()) {
                                        remover = true;
                                    } else if ("ok".equals(estoque) && prod.getQuantidadeEstoque() <= prod.getEstoqueMinimo()) {
                                        remover = true;
                                    }
                                }
                                
                                if (remover) {
                                    iterator.remove();
                                }
                            }
                        }
                        
                    } catch (Exception e) {
                        mensagem = "Erro ao buscar produtos: " + e.getMessage();
                        tipoMensagem = "danger";
                    }
                }
            %>
            
            <% if (!mensagem.isEmpty()) { %>
                <div class="alert alert-<%= tipoMensagem %> alert-custom">
                    <i class="fas fa-<%= tipoMensagem.equals("success") ? "check-circle" : "exclamation-triangle" %> me-2"></i>
                    <%= mensagem %>
                </div>
            <% } %>
            
            <!-- Resultados da Busca -->
            <% if (temFiltros) { %>
                <div class="search-results">
                    <h4 class="mb-3">
                        <i class="fas fa-list me-2"></i>
                        Resultados da Busca
                        <% if (resultados != null) { %>
                            <span class="badge bg-primary"><%= resultados.size() %> produto(s) encontrado(s)</span>
                        <% } %>
                    </h4>
                    
                    <% if (resultados != null && !resultados.isEmpty()) { %>
                        <div class="table-responsive">
                            <table class="table table-custom">
                                <thead>
                                    <tr>
                                        <th>ID</th>
                                        <th>Nome</th>
                                        <th>Categoria</th>
                                        <th>Marca</th>
                                        <th>Preço</th>
                                        <th>Estoque</th>
                                        <th>Status</th>
                                        <th>Ações</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <%
                                        DecimalFormat df = new DecimalFormat("#,##0.00");
                                        
                                        for (Produtos prod : resultados) {
                                    %>
                                        <tr>
                                            <td><%= prod.getId() %></td>
                                            <td>
                                                <strong><%= prod.getNome() %></strong>
                                                <% if (prod.getDescricao() != null && !prod.getDescricao().isEmpty()) { %>
                                                    <br><small class="text-muted"><%= prod.getDescricao().length() > 50 ? prod.getDescricao().substring(0, 50) + "..." : prod.getDescricao() %></small>
                                                <% } %>
                                            </td>
                                            <td><%= prod.getCategoria() != null ? prod.getCategoria() : "-" %></td>
                                            <td><%= prod.getMarca() != null ? prod.getMarca() : "-" %></td>
                                            <td>R$ <%= df.format(prod.getPreco()) %></td>
                                            <td>
                                                <span class="<%= prod.getQuantidadeEstoque() <= prod.getEstoqueMinimo() ? "stock-low" : "stock-ok" %>">
                                                    <%= prod.getQuantidadeEstoque() %>
                                                </span>
                                                <% if (prod.getEstoqueMinimo() > 0) { %>
                                                    <br><small class="text-muted">Mín: <%= prod.getEstoqueMinimo() %></small>
                                                <% } %>
                                            </td>
                                            <td>
                                                <span class="status-badge status-<%= prod.getStatus().toLowerCase() %>">
                                                    <%= prod.getStatus() %>
                                                </span>
                                            </td>
                                            <td class="actions-column">
                                                <a href="detalhes.jsp?id=<%= prod.getId() %>" class="btn btn-primary-custom btn-custom" title="Ver Detalhes">
                                                    <i class="fas fa-eye"></i>
                                                </a>
                                                <a href="editar.jsp?id=<%= prod.getId() %>" class="btn btn-warning-custom btn-custom" title="Editar">
                                                    <i class="fas fa-edit"></i>
                                                </a>
                                            </td>
                                        </tr>
                                    <% } %>
                                </tbody>
                            </table>
                        </div>
                    <% } else { %>
                        <div class="no-results">
                            <i class="fas fa-search fa-3x mb-3"></i>
                            <h4>Nenhum produto encontrado</h4>
                            <p>Tente ajustar os filtros de busca ou <a href="listar.jsp">visualizar todos os produtos</a>.</p>
                        </div>
                    <% } %>
                </div>
            <% } else { %>
                <div class="text-center py-5">
                    <i class="fas fa-search fa-3x text-muted mb-3"></i>
                    <h4 class="text-muted">Busque por produtos</h4>
                    <p class="text-muted">Use os filtros acima para encontrar produtos específicos ou clique em uma categoria na busca rápida.</p>
                </div>
            <% } %>
            
            <!-- Botões de Navegação -->
            <div class="text-center mt-4">
                <a href="cadastrar.jsp" class="btn btn-success-custom btn-custom">
                    <i class="fas fa-plus me-2"></i>
                    Novo Produto
                </a>
                <a href="listar.jsp" class="btn btn-primary-custom btn-custom">
                    <i class="fas fa-list me-2"></i>
                    Listar Todos
                </a>
                <a href="../index.html" class="btn btn-secondary-custom btn-custom">
                    <i class="fas fa-home me-2"></i>
                    Voltar ao Início
                </a>
            </div>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
