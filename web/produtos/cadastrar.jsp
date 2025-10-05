<%-- 
    Document   : Cadastrar Produto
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
    <title>Cadastrar Produto - Sistema de Gestão</title>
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
                        <a class="nav-link active" href="cadastrar.jsp">Cadastrar</a>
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
                        <i class="fas fa-plus-circle me-2"></i>
                        Cadastrar Novo Produto
                    </h2>
                    
                    <%
                        String mensagem = "";
                        String tipoMensagem = "";
                        
                        if (request.getMethod().equals("POST")) {
                            try {
                                // Instância do Objeto
                                Produtos prod = new Produtos();
                                
                                // Atribuir valores ao objeto
                                prod.setNome(request.getParameter("nome"));
                                prod.setDescricao(request.getParameter("descricao"));
                                prod.setPreco(Double.parseDouble(request.getParameter("preco")));
                                prod.setCategoria(request.getParameter("categoria"));
                                prod.setMarca(request.getParameter("marca"));
                                prod.setCodigoBarras(request.getParameter("codigoBarras"));
                                prod.setPeso(Double.parseDouble(request.getParameter("peso")));
                                prod.setDimensoes(request.getParameter("dimensoes"));
                                prod.setFornecedor(request.getParameter("fornecedor"));
                                
                                String dataValidadeStr = request.getParameter("dataValidade");
                                if (dataValidadeStr != null && !dataValidadeStr.isEmpty()) {
                                    prod.setDataValidade(LocalDate.parse(dataValidadeStr));
                                }
                                
                                prod.setStatus(request.getParameter("status"));
                                prod.setEstoqueMinimo(Integer.parseInt(request.getParameter("estoqueMinimo")));
                                prod.setQuantidadeEstoque(Integer.parseInt(request.getParameter("quantidadeEstoque")));
                                
                                // Gravar no banco
                                ProdutoDAO prodDAO = new ProdutoDAO();
                                if (prodDAO.cadastrar(prod)) {
                                    mensagem = "Produto cadastrado com sucesso!";
                                    tipoMensagem = "success";
                                } else {
                                    mensagem = "Erro ao cadastrar produto. Tente novamente.";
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
                    
                    <form method="POST" action="cadastrar.jsp">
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
                                               placeholder="Digite o nome do produto" required>
                                    </div>
                                </div>
                                <div class="col-md-6">
                                    <div class="form-group">
                                        <label for="categoria" class="form-label">
                                            Categoria <span class="required">*</span>
                                        </label>
                                        <select class="form-control" id="categoria" name="categoria" required>
                                            <option value="">Selecione uma categoria</option>
                                            <option value="Eletrônicos">Eletrônicos</option>
                                            <option value="Roupas">Roupas</option>
                                            <option value="Casa e Jardim">Casa e Jardim</option>
                                            <option value="Esportes">Esportes</option>
                                            <option value="Livros">Livros</option>
                                            <option value="Alimentação">Alimentação</option>
                                            <option value="Saúde">Saúde</option>
                                            <option value="Automotivo">Automotivo</option>
                                            <option value="Outros">Outros</option>
                                        </select>
                                    </div>
                                </div>
                            </div>
                            <div class="form-group">
                                <label for="descricao" class="form-label">Descrição</label>
                                <textarea class="form-control" id="descricao" name="descricao" rows="3" 
                                          placeholder="Descreva o produto detalhadamente"></textarea>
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
                                                   step="0.01" min="0" placeholder="0.00" required>
                                        </div>
                                    </div>
                                </div>
                                <div class="col-md-4">
                                    <div class="form-group">
                                        <label for="marca" class="form-label">Marca</label>
                                        <input type="text" class="form-control" id="marca" name="marca" 
                                               placeholder="Digite a marca">
                                    </div>
                                </div>
                                <div class="col-md-4">
                                    <div class="form-group">
                                        <label for="codigoBarras" class="form-label">Código de Barras</label>
                                        <input type="text" class="form-control" id="codigoBarras" name="codigoBarras" 
                                               placeholder="Código de barras">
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
                                                   step="0.001" min="0" placeholder="0.000">
                                            <span class="input-group-text">kg</span>
                                        </div>
                                    </div>
                                </div>
                                <div class="col-md-8">
                                    <div class="form-group">
                                        <label for="dimensoes" class="form-label">Dimensões</label>
                                        <input type="text" class="form-control" id="dimensoes" name="dimensoes" 
                                               placeholder="Ex: 20x15x10 cm">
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
                                               min="0" placeholder="0" required>
                                    </div>
                                </div>
                                <div class="col-md-4">
                                    <div class="form-group">
                                        <label for="estoqueMinimo" class="form-label">
                                            Estoque Mínimo <span class="required">*</span>
                                        </label>
                                        <input type="number" class="form-control" id="estoqueMinimo" name="estoqueMinimo" 
                                               min="0" placeholder="0" required>
                                    </div>
                                </div>
                                <div class="col-md-4">
                                    <div class="form-group">
                                        <label for="status" class="form-label">
                                            Status <span class="required">*</span>
                                        </label>
                                        <select class="form-control" id="status" name="status" required>
                                            <option value="ATIVO">Ativo</option>
                                            <option value="INATIVO">Inativo</option>
                                            <option value="DESCONTINUADO">Descontinuado</option>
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
                                               placeholder="Nome do fornecedor">
                                    </div>
                                </div>
                                <div class="col-md-6">
                                    <div class="form-group">
                                        <label for="dataValidade" class="form-label">Data de Validade</label>
                                        <input type="date" class="form-control" id="dataValidade" name="dataValidade">
                                    </div>
                                </div>
                            </div>
                        </div>
                        
                        <!-- Botões -->
                        <div class="text-center mt-4">
                            <button type="submit" class="btn btn-success-custom btn-custom">
                                <i class="fas fa-save me-2"></i>
                                Cadastrar Produto
                            </button>
                            <a href="listar.jsp" class="btn btn-primary-custom btn-custom">
                                <i class="fas fa-list me-2"></i>
                                Ver Produtos
                            </a>
                            <a href="../index.html" class="btn btn-secondary-custom btn-custom">
                                <i class="fas fa-home me-2"></i>
                                Voltar ao Início
                            </a>
                        </div>
                    </form>
                </div>
            </div>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    <script>
        // Validação em tempo real
        document.addEventListener('DOMContentLoaded', function() {
            const form = document.querySelector('form');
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
            precoField.addEventListener('input', function() {
                if (this.value < 0) {
                    this.value = 0;
                }
            });
            
            // Validação de quantidades
            const quantidadeFields = ['quantidadeEstoque', 'estoqueMinimo'];
            quantidadeFields.forEach(fieldId => {
                const field = document.getElementById(fieldId);
                field.addEventListener('input', function() {
                    if (this.value < 0) {
                        this.value = 0;
                    }
                });
            });
        });
    </script>
</body>
</html>
