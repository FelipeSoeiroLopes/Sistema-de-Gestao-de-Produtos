<%-- 
    Document   : Detalhes do Produto
    Created on : 04/10/2025
    Author     : Felipe Soeiro Lopes
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="model.Produtos"%>
<%@page import="model.DAO.ProdutoDAO"%>
<%@page import="java.text.DecimalFormat"%>
<%@page import="java.time.format.DateTimeFormatter"%>

<!DOCTYPE html>
<html lang="pt-BR">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Detalhes do Produto - Sistema de Gestão</title>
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
        
        .btn-warning-custom {
            background: linear-gradient(45deg, var(--warning-color), #f7dc6f);
            color: white;
        }
        
        .btn-warning-custom:hover {
            background: linear-gradient(45deg, #d68910, var(--warning-color));
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(243, 156, 18, 0.4);
        }
        
        .btn-danger-custom {
            background: linear-gradient(45deg, var(--danger-color), #f1948a);
            color: white;
        }
        
        .btn-danger-custom:hover {
            background: linear-gradient(45deg, #c0392b, var(--danger-color));
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(231, 76, 60, 0.4);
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
        
        .info-card {
            background: #f8f9fa;
            border-radius: 15px;
            padding: 1.5rem;
            margin: 1rem 0;
            border-left: 5px solid var(--secondary-color);
        }
        
        .info-title {
            color: var(--primary-color);
            font-weight: 600;
            margin-bottom: 1rem;
            font-size: 1.1rem;
        }
        
        .info-item {
            margin-bottom: 0.8rem;
            padding: 0.5rem 0;
            border-bottom: 1px solid #e9ecef;
        }
        
        .info-item:last-child {
            border-bottom: none;
            margin-bottom: 0;
        }
        
        .info-label {
            font-weight: 600;
            color: var(--primary-color);
            display: inline-block;
            width: 150px;
        }
        
        .info-value {
            color: #495057;
        }
        
        .status-badge {
            padding: 6px 15px;
            border-radius: 20px;
            font-size: 0.9rem;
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
        
        .alert-custom {
            border-radius: 15px;
            border: none;
            padding: 1rem 1.5rem;
            margin: 1rem 0;
        }
        
        .product-header {
            background: linear-gradient(45deg, var(--primary-color), #34495e);
            color: white;
            border-radius: 15px;
            padding: 2rem;
            margin-bottom: 2rem;
            text-align: center;
        }
        
        .product-name {
            font-size: 2rem;
            font-weight: 700;
            margin-bottom: 0.5rem;
        }
        
        .product-id {
            font-size: 1.1rem;
            opacity: 0.9;
        }
        
        .stats-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
            gap: 1rem;
            margin: 2rem 0;
        }
        
        .stat-card {
            background: linear-gradient(45deg, var(--secondary-color), #5dade2);
            color: white;
            border-radius: 15px;
            padding: 1.5rem;
            text-align: center;
        }
        
        .stat-number {
            font-size: 2rem;
            font-weight: 700;
            margin-bottom: 0.5rem;
        }
        
        .stat-label {
            font-size: 0.9rem;
            opacity: 0.9;
        }
        
        @media (max-width: 768px) {
            .container-custom {
                margin: 1rem;
                padding: 1rem;
            }
            
            .product-name {
                font-size: 1.5rem;
            }
            
            .info-label {
                width: 120px;
                font-size: 0.9rem;
            }
            
            .stats-grid {
                grid-template-columns: 1fr;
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
                        <a class="nav-link" href="buscar.jsp">Buscar</a>
                    </li>
                </ul>
            </div>
        </div>
    </nav>

    <div class="container">
        <div class="container-custom">
            <%
                String mensagem = "";
                String tipoMensagem = "";
                Produtos produto = null;
                
                // Buscar produto
                try {
                    String idParam = request.getParameter("id");
                    if (idParam != null && !idParam.isEmpty()) {
                        int id = Integer.parseInt(idParam);
                        ProdutoDAO prodDAO = new ProdutoDAO();
                        produto = prodDAO.consultarPorId(id);
                        
                        if (produto == null) {
                            mensagem = "Produto não encontrado!";
                            tipoMensagem = "danger";
                        }
                    } else {
                        mensagem = "ID do produto não fornecido!";
                        tipoMensagem = "danger";
                    }
                } catch (Exception e) {
                    mensagem = "Erro ao carregar produto: " + e.getMessage();
                    tipoMensagem = "danger";
                }
            %>
            
            <% if (!mensagem.isEmpty()) { %>
                <div class="alert alert-<%= tipoMensagem %> alert-custom">
                    <i class="fas fa-<%= tipoMensagem.equals("success") ? "check-circle" : "exclamation-triangle" %> me-2"></i>
                    <%= mensagem %>
                </div>
            <% } %>
            
            <% if (produto != null) { %>
                <!-- Cabeçalho do Produto -->
                <div class="product-header">
                    <div class="product-name">
                        <i class="fas fa-box me-2"></i>
                        <%= produto.getNome() %>
                    </div>
                    <div class="product-id">ID: <%= produto.getId() %></div>
                </div>
                
                <!-- Estatísticas Rápidas -->
                <div class="stats-grid">
                    <div class="stat-card">
                        <div class="stat-number">R$ <%= String.format("%.2f", produto.getPreco()) %></div>
                        <div class="stat-label">Preço Unitário</div>
                    </div>
                    <div class="stat-card">
                        <div class="stat-number <%= produto.getQuantidadeEstoque() <= produto.getEstoqueMinimo() ? "stock-low" : "stock-ok" %>">
                            <%= produto.getQuantidadeEstoque() %>
                        </div>
                        <div class="stat-label">Estoque Atual</div>
                    </div>
                    <div class="stat-card">
                        <div class="stat-number">R$ <%= String.format("%.2f", produto.getPreco() * produto.getQuantidadeEstoque()) %></div>
                        <div class="stat-label">Valor Total Estoque</div>
                    </div>
                    <div class="stat-card">
                        <div class="stat-number">
                            <span class="status-badge status-<%= produto.getStatus().toLowerCase() %>">
                                <%= produto.getStatus() %>
                            </span>
                        </div>
                        <div class="stat-label">Status</div>
                    </div>
                </div>
                
                <!-- Informações Detalhadas -->
                <div class="row">
                    <div class="col-lg-6">
                        <!-- Informações Básicas -->
                        <div class="info-card">
                            <h5 class="info-title">
                                <i class="fas fa-info-circle me-2"></i>
                                Informações Básicas
                            </h5>
                            <div class="info-item">
                                <span class="info-label">Nome:</span>
                                <span class="info-value"><%= produto.getNome() %></span>
                            </div>
                            <div class="info-item">
                                <span class="info-label">Categoria:</span>
                                <span class="info-value"><%= produto.getCategoria() != null ? produto.getCategoria() : "Não informado" %></span>
                            </div>
                            <div class="info-item">
                                <span class="info-label">Marca:</span>
                                <span class="info-value"><%= produto.getMarca() != null ? produto.getMarca() : "Não informado" %></span>
                            </div>
                            <div class="info-item">
                                <span class="info-label">Código de Barras:</span>
                                <span class="info-value"><%= produto.getCodigoBarras() != null ? produto.getCodigoBarras() : "Não informado" %></span>
                            </div>
                            <% if (produto.getDescricao() != null && !produto.getDescricao().isEmpty()) { %>
                                <div class="info-item">
                                    <span class="info-label">Descrição:</span>
                                    <span class="info-value"><%= produto.getDescricao() %></span>
                                </div>
                            <% } %>
                        </div>
                        
                        <!-- Informações Comerciais -->
                        <div class="info-card">
                            <h5 class="info-title">
                                <i class="fas fa-dollar-sign me-2"></i>
                                Informações Comerciais
                            </h5>
                            <div class="info-item">
                                <span class="info-label">Preço:</span>
                                <span class="info-value">R$ <%= String.format("%.2f", produto.getPreco()) %></span>
                            </div>
                            <div class="info-item">
                                <span class="info-label">Fornecedor:</span>
                                <span class="info-value"><%= produto.getFornecedor() != null ? produto.getFornecedor() : "Não informado" %></span>
                            </div>
                            <div class="info-item">
                                <span class="info-label">Data de Cadastro:</span>
                                <span class="info-value"><%= produto.getDataCadastro().format(DateTimeFormatter.ofPattern("dd/MM/yyyy")) %></span>
                            </div>
                            <% if (produto.getDataValidade() != null) { %>
                                <div class="info-item">
                                    <span class="info-label">Data de Validade:</span>
                                    <span class="info-value"><%= produto.getDataValidade().format(DateTimeFormatter.ofPattern("dd/MM/yyyy")) %></span>
                                </div>
                            <% } %>
                        </div>
                    </div>
                    
                    <div class="col-lg-6">
                        <!-- Informações Físicas -->
                        <div class="info-card">
                            <h5 class="info-title">
                                <i class="fas fa-weight me-2"></i>
                                Informações Físicas
                            </h5>
                            <div class="info-item">
                                <span class="info-label">Peso:</span>
                                <span class="info-value"><%= produto.getPeso() > 0 ? String.format("%.3f kg", produto.getPeso()) : "Não informado" %></span>
                            </div>
                            <div class="info-item">
                                <span class="info-label">Dimensões:</span>
                                <span class="info-value"><%= produto.getDimensoes() != null ? produto.getDimensoes() : "Não informado" %></span>
                            </div>
                        </div>
                        
                        <!-- Informações de Estoque -->
                        <div class="info-card">
                            <h5 class="info-title">
                                <i class="fas fa-warehouse me-2"></i>
                                Informações de Estoque
                            </h5>
                            <div class="info-item">
                                <span class="info-label">Quantidade Atual:</span>
                                <span class="info-value <%= produto.getQuantidadeEstoque() <= produto.getEstoqueMinimo() ? "stock-low" : "stock-ok" %>">
                                    <%= produto.getQuantidadeEstoque() %> unidades
                                </span>
                            </div>
                            <div class="info-item">
                                <span class="info-label">Estoque Mínimo:</span>
                                <span class="info-value"><%= produto.getEstoqueMinimo() %> unidades</span>
                            </div>
                            <div class="info-item">
                                <span class="info-label">Status do Estoque:</span>
                                <span class="info-value">
                                    <% if (produto.getQuantidadeEstoque() <= produto.getEstoqueMinimo()) { %>
                                        <span class="text-danger">
                                            <i class="fas fa-exclamation-triangle me-1"></i>
                                            Estoque Baixo
                                        </span>
                                    <% } else { %>
                                        <span class="text-success">
                                            <i class="fas fa-check-circle me-1"></i>
                                            Estoque OK
                                        </span>
                                    <% } %>
                                </span>
                            </div>
                            <div class="info-item">
                                <span class="info-label">Valor Total:</span>
                                <span class="info-value">R$ <%= String.format("%.2f", produto.getPreco() * produto.getQuantidadeEstoque()) %></span>
                            </div>
                        </div>
                    </div>
                </div>
                
                <!-- Botões de Ação -->
                <div class="text-center mt-4">
                    <a href="editar.jsp?id=<%= produto.getId() %>" class="btn btn-warning-custom btn-custom">
                        <i class="fas fa-edit me-2"></i>
                        Editar Produto
                    </a>
                    <a href="listar.jsp" class="btn btn-primary-custom btn-custom">
                        <i class="fas fa-list me-2"></i>
                        Voltar à Lista
                    </a>
                    <a href="cadastrar.jsp" class="btn btn-success-custom btn-custom">
                        <i class="fas fa-plus me-2"></i>
                        Novo Produto
                    </a>
                    <button class="btn btn-danger-custom btn-custom" 
                            onclick="confirmarExclusao(<%= produto.getId() %>, '<%= produto.getNome() %>')">
                        <i class="fas fa-trash me-2"></i>
                        Excluir Produto
                    </button>
                </div>
            <% } else { %>
                <div class="text-center py-5">
                    <i class="fas fa-exclamation-triangle fa-3x text-warning mb-3"></i>
                    <h4 class="text-warning">Produto não encontrado</h4>
                    <p class="text-muted">O produto solicitado não foi encontrado ou não existe.</p>
                    <a href="listar.jsp" class="btn btn-primary-custom btn-custom">
                        <i class="fas fa-list me-2"></i>
                        Voltar à Lista
                    </a>
                </div>
            <% } %>
        </div>
    </div>

    <!-- Modal de Confirmação -->
    <div class="modal fade" id="confirmModal" tabindex="-1">
        <div class="modal-dialog">
            <div class="modal-content">
                <div class="modal-header">
                    <h5 class="modal-title">
                        <i class="fas fa-exclamation-triangle text-warning me-2"></i>
                        Confirmar Exclusão
                    </h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
                </div>
                <div class="modal-body">
                    <p>Tem certeza que deseja excluir o produto <strong id="produtoNome"></strong>?</p>
                    <p class="text-danger"><small>Esta ação não pode ser desfeita!</small></p>
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Cancelar</button>
                    <a href="#" id="confirmDelete" class="btn btn-danger">
                        <i class="fas fa-trash me-2"></i>
                        Excluir
                    </a>
                </div>
            </div>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    <script>
        function confirmarExclusao(id, nome) {
            document.getElementById('produtoNome').textContent = nome;
            document.getElementById('confirmDelete').href = 'listar.jsp?action=delete&id=' + id;
            
            var modal = new bootstrap.Modal(document.getElementById('confirmModal'));
            modal.show();
        }
    </script>
</body>
</html>
