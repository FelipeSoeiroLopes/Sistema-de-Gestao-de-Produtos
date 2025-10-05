<%-- 
    Document   : Listar Produtos
    Created on : 04/10/2025
    Author     : Felipe Soeiro Lopes
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="model.Produtos"%>
<%@page import="model.DAO.ProdutoDAO"%>
<%@page import="java.util.List"%>
<%@page import="java.text.DecimalFormat"%>
<%@page import="java.time.format.DateTimeFormatter"%>

<!DOCTYPE html>
<html lang="pt-BR">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Listar Produtos - Sistema de Gestão</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">
    <link href="https://cdn.datatables.net/1.13.4/css/dataTables.bootstrap5.min.css" rel="stylesheet">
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
            padding: 8px 20px;
            border-radius: 20px;
            font-weight: 600;
            text-transform: uppercase;
            letter-spacing: 0.5px;
            transition: all 0.3s ease;
            border: none;
            margin: 0.2rem;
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
        
        .btn-info-custom {
            background: linear-gradient(45deg, #17a2b8, #6f42c1);
            color: white;
        }
        
        .btn-info-custom:hover {
            background: linear-gradient(45deg, #138496, #17a2b8);
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(23, 162, 184, 0.4);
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
        
        .stats-cards {
            margin-bottom: 2rem;
        }
        
        .stat-card {
            background: linear-gradient(45deg, var(--secondary-color), #5dade2);
            color: white;
            border-radius: 15px;
            padding: 1.5rem;
            text-align: center;
            margin: 0.5rem 0;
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
            
            .table-responsive {
                font-size: 0.8rem;
            }
            
            .btn-custom {
                padding: 6px 12px;
                font-size: 0.8rem;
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
                        <a class="nav-link active" href="listar.jsp">Listar</a>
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
            <h2 class="page-title">
                <i class="fas fa-list me-2"></i>
                Lista de Produtos
            </h2>
            
            <%
                String mensagem = "";
                String tipoMensagem = "";
                
                // Processar exclusão se solicitada
                if (request.getParameter("action") != null && request.getParameter("action").equals("delete")) {
                    try {
                        int id = Integer.parseInt(request.getParameter("id"));
                        ProdutoDAO prodDAO = new ProdutoDAO();
                        if (prodDAO.excluir(id)) {
                            mensagem = "Produto excluído com sucesso!";
                            tipoMensagem = "success";
                        } else {
                            mensagem = "Erro ao excluir produto.";
                            tipoMensagem = "danger";
                        }
                    } catch (Exception e) {
                        mensagem = "Erro ao processar exclusão: " + e.getMessage();
                        tipoMensagem = "danger";
                    }
                }
                
                // Buscar produtos
                List<Produtos> lista = null;
                int totalProdutos = 0;
                int produtosAtivos = 0;
                int produtosEstoqueBaixo = 0;
                double valorTotalEstoque = 0;
                
                try {
                    ProdutoDAO prodDAO = new ProdutoDAO();
                    lista = prodDAO.consultarGeral();
                    
                    if (lista != null) {
                        totalProdutos = lista.size();
                        DecimalFormat df = new DecimalFormat("#,##0.00");
                        
                        for (Produtos prod : lista) {
                            if ("ATIVO".equals(prod.getStatus())) {
                                produtosAtivos++;
                            }
                            if (prod.getQuantidadeEstoque() <= prod.getEstoqueMinimo()) {
                                produtosEstoqueBaixo++;
                            }
                            valorTotalEstoque += prod.getPreco() * prod.getQuantidadeEstoque();
                        }
                    }
                } catch (Exception e) {
                    mensagem = "Erro ao carregar produtos: " + e.getMessage();
                    tipoMensagem = "danger";
                }
            %>
            
            <% if (!mensagem.isEmpty()) { %>
                <div class="alert alert-<%= tipoMensagem %> alert-custom">
                    <i class="fas fa-<%= tipoMensagem.equals("success") ? "check-circle" : "exclamation-triangle" %> me-2"></i>
                    <%= mensagem %>
                </div>
            <% } %>
            
            <!-- Estatísticas -->
            <div class="row stats-cards">
                <div class="col-md-3">
                    <div class="stat-card">
                        <div class="stat-number"><%= totalProdutos %></div>
                        <div class="stat-label">Total de Produtos</div>
                    </div>
                </div>
                <div class="col-md-3">
                    <div class="stat-card">
                        <div class="stat-number"><%= produtosAtivos %></div>
                        <div class="stat-label">Produtos Ativos</div>
                    </div>
                </div>
                <div class="col-md-3">
                    <div class="stat-card">
                        <div class="stat-number"><%= produtosEstoqueBaixo %></div>
                        <div class="stat-label">Estoque Baixo</div>
                    </div>
                </div>
                <div class="col-md-3">
                    <div class="stat-card">
                        <div class="stat-number">R$ <%= String.format("%.2f", valorTotalEstoque) %></div>
                        <div class="stat-label">Valor Total Estoque</div>
                    </div>
                </div>
            </div>
            
            <!-- Botões de Ação -->
            <div class="text-center mb-4">
                <a href="cadastrar.jsp" class="btn btn-success-custom btn-custom">
                    <i class="fas fa-plus me-2"></i>
                    Novo Produto
                </a>
                <a href="buscar.jsp" class="btn btn-primary-custom btn-custom">
                    <i class="fas fa-search me-2"></i>
                    Buscar Produtos
                </a>
                <a href="../index.html" class="btn btn-info-custom btn-custom">
                    <i class="fas fa-home me-2"></i>
                    Voltar ao Início
                </a>
            </div>
            
            <!-- Tabela de Produtos -->
            <% if (lista != null && !lista.isEmpty()) { %>
                <div class="table-responsive">
                    <table class="table table-custom" id="produtosTable">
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
                                DateTimeFormatter dateFormatter = DateTimeFormatter.ofPattern("dd/MM/yyyy");
                                
                                for (Produtos prod : lista) {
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
                                        <a href="detalhes.jsp?id=<%= prod.getId() %>" class="btn btn-info-custom btn-custom" title="Ver Detalhes">
                                            <i class="fas fa-eye"></i>
                                        </a>
                                        <a href="editar.jsp?id=<%= prod.getId() %>" class="btn btn-warning-custom btn-custom" title="Editar">
                                            <i class="fas fa-edit"></i>
                                        </a>
                                        <button class="btn btn-danger-custom btn-custom" 
                                                onclick="confirmarExclusao(<%= prod.getId() %>, '<%= prod.getNome() %>')" 
                                                title="Excluir">
                                            <i class="fas fa-trash"></i>
                                        </button>
                                    </td>
                                </tr>
                            <% } %>
                        </tbody>
                    </table>
                </div>
            <% } else { %>
                <div class="text-center py-5">
                    <i class="fas fa-box-open fa-3x text-muted mb-3"></i>
                    <h4 class="text-muted">Nenhum produto cadastrado</h4>
                    <p class="text-muted">Comece cadastrando seu primeiro produto!</p>
                    <a href="cadastrar.jsp" class="btn btn-success-custom btn-custom">
                        <i class="fas fa-plus me-2"></i>
                        Cadastrar Primeiro Produto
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
    <script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
    <script src="https://cdn.datatables.net/1.13.4/js/jquery.dataTables.min.js"></script>
    <script src="https://cdn.datatables.net/1.13.4/js/dataTables.bootstrap5.min.js"></script>
    
    <script>
        $(document).ready(function() {
            $('#produtosTable').DataTable({
                "language": {
                    "url": "//cdn.datatables.net/plug-ins/1.13.4/i18n/pt-BR.json"
                },
                "pageLength": 10,
                "order": [[ 0, "desc" ]],
                "columnDefs": [
                    { "orderable": false, "targets": 7 }
                ]
            });
        });
        
        function confirmarExclusao(id, nome) {
            document.getElementById('produtoNome').textContent = nome;
            document.getElementById('confirmDelete').href = 'listar.jsp?action=delete&id=' + id;
            
            var modal = new bootstrap.Modal(document.getElementById('confirmModal'));
            modal.show();
        }
    </script>
</body>
</html>
