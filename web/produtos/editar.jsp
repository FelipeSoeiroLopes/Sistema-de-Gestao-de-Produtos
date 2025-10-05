<%-- 
    Document   : Editar Produto
    Created on : 04/10/2025
    Author     : Felipe Soeiro Lopes
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="model.Produtos"%>
<%@page import="model.DAO.ProdutoDAO"%>
<%@page import="java.time.LocalDate"%>
<%@page import="java.time.format.DateTimeFormatter"%>

<!DOCTYPE html>
<html lang="pt-BR">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Editar Produto - Sistema de Gestão</title>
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
        
        .form-container {
            background: white;
            border-radius: 20px;
            padding: 2rem;
            margin: 2rem 0;
            box-shadow: 0 20px 40px rgba(0,0,0,0.1);
        }
        
        .form-title {
            color: var(--primary-color);
            font-weight: 700;
            margin-bottom: 2rem;
            text-align: center;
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
        
        .btn-custom {
            padding: 12px 30px;
            border-radius: 25px;
            font-weight: 600;
            text-transform: uppercase;
            letter-spacing: 1px;
            transition: all 0.3s ease;
            border: none;
            margin: 0.5rem;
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
        
        .btn-warning-custom {
            background: linear-gradient(45deg, var(--warning-color), #f7dc6f);
            color: white;
        }
        
        .btn-warning-custom:hover {
            background: linear-gradient(45deg, #d68910, var(--warning-color));
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(243, 156, 18, 0.4);
        }
        
        .alert-custom {
            border-radius: 15px;
            border: none;
            padding: 1rem 1.5rem;
            margin: 1rem 0;
        }
        
        .required {
            color: var(--danger-color);
        }
        
        .form-section {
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
        
        .product-info {
            background: linear-gradient(45deg, var(--warning-color), #f7dc6f);
            color: white;
            border-radius: 15px;
            padding: 1rem;
            margin-bottom: 2rem;
            text-align: center;
        }
        
        .product-info h5 {
            margin: 0;
            font-weight: 600;
        }
        
        @media (max-width: 768px) {
            .form-container {
                margin: 1rem;
                padding: 1.5rem;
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
        <div class="row justify-content-center">
            <div class="col-lg-10">
                <div class="form-container">
                    <h2 class="form-title">
                        <i class="fas fa-edit me-2"></i>
                        Editar Produto
                    </h2>
                    
                    <%
                        String mensagem = "";
                        String tipoMensagem = "";
                        Produtos produto = null;
                        
                        // Buscar produto para edição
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
                        
                        // Processar atualização
                        if (request.getMethod().equals("POST") && produto != null) {
                            try {
                                // Atualizar valores do objeto
                                produto.setNome(request.getParameter("nome"));
                                produto.setDescricao(request.getParameter("descricao"));
                                produto.setPreco(Double.parseDouble(request.getParameter("preco")));
                                produto.setCategoria(request.getParameter("categoria"));
                                produto.setMarca(request.getParameter("marca"));
                                produto.setCodigoBarras(request.getParameter("codigoBarras"));
                                produto.setPeso(Double.parseDouble(request.getParameter("peso")));
                                produto.setDimensoes(request.getParameter("dimensoes"));
                                produto.setFornecedor(request.getParameter("fornecedor"));
                                
                                String dataValidadeStr = request.getParameter("dataValidade");
                                if (dataValidadeStr != null && !dataValidadeStr.isEmpty()) {
                                    produto.setDataValidade(LocalDate.parse(dataValidadeStr));
                                } else {
                                    produto.setDataValidade(null);
                                }
                                
                                produto.setStatus(request.getParameter("status"));
                                produto.setEstoqueMinimo(Integer.parseInt(request.getParameter("estoqueMinimo")));
                                produto.setQuantidadeEstoque(Integer.parseInt(request.getParameter("quantidadeEstoque")));
                                
                                // Atualizar no banco
                                ProdutoDAO prodDAO = new ProdutoDAO();
                                if (prodDAO.atualizar(produto)) {
                                    mensagem = "Produto atualizado com sucesso!";
                                    tipoMensagem = "success";
                                } else {
                                    mensagem = "Erro ao atualizar produto. Tente novamente.";
                                    tipoMensagem = "danger";
                                }
                            } catch (Exception e) {
                                mensagem = "Erro ao processar dados: " + e.getMessage();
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
                    
                    <% if (produto != null) { %>
                        <!-- Informações do Produto -->
                        <div class="product-info">
                            <h5>
                                <i class="fas fa-box me-2"></i>
                                Editando: <%= produto.getNome() %> (ID: <%= produto.getId() %>)
                            </h5>
                        </div>
                        
                        <form method="POST" action="editar.jsp?id=<%= produto.getId() %>">
                            <!-- Informações Básicas -->
                            <div class="form-section">
                                <h5 class="section-title">
                                    <i class="fas fa-info-circle me-2"></i>
                                    Informações Básicas
                                </h5>
                                <div class="row">
                                    <div class="col-md-6">
                                        <div class="form-group">
                                            <label for="nome" class="form-label">
                                                Nome do Produto <span class="required">*</span>
                                            </label>
                                            <input type="text" class="form-control" id="nome" name="nome" 
                                                   value="<%= produto.getNome() != null ? produto.getNome() : "" %>" required>
                                        </div>
                                    </div>
                                    <div class="col-md-6">
                                        <div class="form-group">
                                            <label for="categoria" class="form-label">
                                                Categoria <span class="required">*</span>
                                            </label>
                                            <select class="form-control" id="categoria" name="categoria" required>
                                                <option value="">Selecione uma categoria</option>
                                                <option value="Eletrônicos" <%= "Eletrônicos".equals(produto.getCategoria()) ? "selected" : "" %>>Eletrônicos</option>
                                                <option value="Roupas" <%= "Roupas".equals(produto.getCategoria()) ? "selected" : "" %>>Roupas</option>
                                                <option value="Casa e Jardim" <%= "Casa e Jardim".equals(produto.getCategoria()) ? "selected" : "" %>>Casa e Jardim</option>
                                                <option value="Esportes" <%= "Esportes".equals(produto.getCategoria()) ? "selected" : "" %>>Esportes</option>
                                                <option value="Livros" <%= "Livros".equals(produto.getCategoria()) ? "selected" : "" %>>Livros</option>
                                                <option value="Alimentação" <%= "Alimentação".equals(produto.getCategoria()) ? "selected" : "" %>>Alimentação</option>
                                                <option value="Saúde" <%= "Saúde".equals(produto.getCategoria()) ? "selected" : "" %>>Saúde</option>
                                                <option value="Automotivo" <%= "Automotivo".equals(produto.getCategoria()) ? "selected" : "" %>>Automotivo</option>
                                                <option value="Outros" <%= "Outros".equals(produto.getCategoria()) ? "selected" : "" %>>Outros</option>
                                            </select>
                                        </div>
                                    </div>
                                </div>
                                <div class="form-group">
                                    <label for="descricao" class="form-label">Descrição</label>
                                    <textarea class="form-control" id="descricao" name="descricao" rows="3"><%= produto.getDescricao() != null ? produto.getDescricao() : "" %></textarea>
                                </div>
                            </div>
                            
                            <!-- Informações Comerciais -->
                            <div class="form-section">
                                <h5 class="section-title">
                                    <i class="fas fa-dollar-sign me-2"></i>
                                    Informações Comerciais
                                </h5>
                                <div class="row">
                                    <div class="col-md-4">
                                        <div class="form-group">
                                            <label for="preco" class="form-label">
                                                Preço <span class="required">*</span>
                                            </label>
                                            <div class="input-group">
                                                <span class="input-group-text">R$</span>
                                                <input type="number" class="form-control" id="preco" name="preco" 
                                                       step="0.01" min="0" value="<%= produto.getPreco() %>" required>
                                            </div>
                                        </div>
                                    </div>
                                    <div class="col-md-4">
                                        <div class="form-group">
                                            <label for="marca" class="form-label">Marca</label>
                                            <input type="text" class="form-control" id="marca" name="marca" 
                                                   value="<%= produto.getMarca() != null ? produto.getMarca() : "" %>">
                                        </div>
                                    </div>
                                    <div class="col-md-4">
                                        <div class="form-group">
                                            <label for="codigoBarras" class="form-label">Código de Barras</label>
                                            <input type="text" class="form-control" id="codigoBarras" name="codigoBarras" 
                                                   value="<%= produto.getCodigoBarras() != null ? produto.getCodigoBarras() : "" %>">
                                        </div>
                                    </div>
                                </div>
                            </div>
                            
                            <!-- Informações Físicas -->
                            <div class="form-section">
                                <h5 class="section-title">
                                    <i class="fas fa-weight me-2"></i>
                                    Informações Físicas
                                </h5>
                                <div class="row">
                                    <div class="col-md-4">
                                        <div class="form-group">
                                            <label for="peso" class="form-label">Peso (kg)</label>
                                            <div class="input-group">
                                                <input type="number" class="form-control" id="peso" name="peso" 
                                                       step="0.001" min="0" value="<%= produto.getPeso() %>">
                                                <span class="input-group-text">kg</span>
                                            </div>
                                        </div>
                                    </div>
                                    <div class="col-md-8">
                                        <div class="form-group">
                                            <label for="dimensoes" class="form-label">Dimensões</label>
                                            <input type="text" class="form-control" id="dimensoes" name="dimensoes" 
                                                   value="<%= produto.getDimensoes() != null ? produto.getDimensoes() : "" %>">
                                        </div>
                                    </div>
                                </div>
                            </div>
                            
                            <!-- Informações de Estoque -->
                            <div class="form-section">
                                <h5 class="section-title">
                                    <i class="fas fa-warehouse me-2"></i>
                                    Informações de Estoque
                                </h5>
                                <div class="row">
                                    <div class="col-md-4">
                                        <div class="form-group">
                                            <label for="quantidadeEstoque" class="form-label">
                                                Quantidade em Estoque <span class="required">*</span>
                                            </label>
                                            <input type="number" class="form-control" id="quantidadeEstoque" name="quantidadeEstoque" 
                                                   min="0" value="<%= produto.getQuantidadeEstoque() %>" required>
                                        </div>
                                    </div>
                                    <div class="col-md-4">
                                        <div class="form-group">
                                            <label for="estoqueMinimo" class="form-label">
                                                Estoque Mínimo <span class="required">*</span>
                                            </label>
                                            <input type="number" class="form-control" id="estoqueMinimo" name="estoqueMinimo" 
                                                   min="0" value="<%= produto.getEstoqueMinimo() %>" required>
                                        </div>
                                    </div>
                                    <div class="col-md-4">
                                        <div class="form-group">
                                            <label for="status" class="form-label">
                                                Status <span class="required">*</span>
                                            </label>
                                            <select class="form-control" id="status" name="status" required>
                                                <option value="ATIVO" <%= "ATIVO".equals(produto.getStatus()) ? "selected" : "" %>>Ativo</option>
                                                <option value="INATIVO" <%= "INATIVO".equals(produto.getStatus()) ? "selected" : "" %>>Inativo</option>
                                                <option value="DESCONTINUADO" <%= "DESCONTINUADO".equals(produto.getStatus()) ? "selected" : "" %>>Descontinuado</option>
                                            </select>
                                        </div>
                                    </div>
                                </div>
                            </div>
                            
                            <!-- Informações Adicionais -->
                            <div class="form-section">
                                <h5 class="section-title">
                                    <i class="fas fa-info me-2"></i>
                                    Informações Adicionais
                                </h5>
                                <div class="row">
                                    <div class="col-md-6">
                                        <div class="form-group">
                                            <label for="fornecedor" class="form-label">Fornecedor</label>
                                            <input type="text" class="form-control" id="fornecedor" name="fornecedor" 
                                                   value="<%= produto.getFornecedor() != null ? produto.getFornecedor() : "" %>">
                                        </div>
                                    </div>
                                    <div class="col-md-6">
                                        <div class="form-group">
                                            <label for="dataValidade" class="form-label">Data de Validade</label>
                                            <input type="date" class="form-control" id="dataValidade" name="dataValidade" 
                                                   value="<%= produto.getDataValidade() != null ? produto.getDataValidade().toString() : "" %>">
                                        </div>
                                    </div>
                                </div>
                            </div>
                            
                            <!-- Botões -->
                            <div class="text-center mt-4">
                                <button type="submit" class="btn btn-success-custom btn-custom">
                                    <i class="fas fa-save me-2"></i>
                                    Salvar Alterações
                                </button>
                                <a href="detalhes.jsp?id=<%= produto.getId() %>" class="btn btn-primary-custom btn-custom">
                                    <i class="fas fa-eye me-2"></i>
                                    Ver Detalhes
                                </a>
                                <a href="listar.jsp" class="btn btn-secondary-custom btn-custom">
                                    <i class="fas fa-list me-2"></i>
                                    Voltar à Lista
                                </a>
                            </div>
                        </form>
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
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    <script>
        // Validação em tempo real
        document.addEventListener('DOMContentLoaded', function() {
            const form = document.querySelector('form');
            if (form) {
                const requiredFields = form.querySelectorAll('[required]');
                
                requiredFields.forEach(field => {
                    field.addEventListener('blur', function() {
                        if (this.value.trim() === '') {
                            this.classList.add('is-invalid');
                        } else {
                            this.classList.remove('is-invalid');
                            this.classList.add('is-valid');
                        }
                    });
                });
                
                // Validação de preço
                const precoField = document.getElementById('preco');
                if (precoField) {
                    precoField.addEventListener('input', function() {
                        if (this.value < 0) {
                            this.value = 0;
                        }
                    });
                }
                
                // Validação de quantidades
                const quantidadeFields = ['quantidadeEstoque', 'estoqueMinimo'];
                quantidadeFields.forEach(fieldId => {
                    const field = document.getElementById(fieldId);
                    if (field) {
                        field.addEventListener('input', function() {
                            if (this.value < 0) {
                                this.value = 0;
                            }
                        });
                    }
                });
            }
        });
    </script>
</body>
</html>
