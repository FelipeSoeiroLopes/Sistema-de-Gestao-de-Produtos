/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package model.DAO;
import model.Produtos;
import Config.ConectaBanco;

import java.sql.*;
import java.sql.Date;
import java.util.*;

/**
 *
 * @author Felipe Soeiro Lopes
 */
public class ProdutoDAO {
    
    // CREATE - Cadastrar produto
    public boolean cadastrar(Produtos prod) throws ClassNotFoundException{    
        Connection conn = null;
        PreparedStatement stmt = null;
        try{
            conn = ConectaBanco.conectar();
            stmt = conn.prepareStatement(
                "INSERT INTO produtos(nome, descricao, preco, categoria, marca, codigo_barras, " +
                "peso, dimensoes, fornecedor, data_validade, status, estoque_minimo, " +
                "quantidade_estoque, data_cadastro) VALUES(?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)"
            );
            
            stmt.setString(1, prod.getNome());
            stmt.setString(2, prod.getDescricao());
            stmt.setDouble(3, prod.getPreco());
            stmt.setString(4, prod.getCategoria());
            stmt.setString(5, prod.getMarca());
            stmt.setString(6, prod.getCodigoBarras());
            stmt.setDouble(7, prod.getPeso());
            stmt.setString(8, prod.getDimensoes());
            stmt.setString(9, prod.getFornecedor());
            stmt.setDate(10, prod.getDataValidade() != null ? Date.valueOf(prod.getDataValidade()) : null);
            stmt.setString(11, prod.getStatus());
            stmt.setInt(12, prod.getEstoqueMinimo());
            stmt.setInt(13, prod.getQuantidadeEstoque());
            stmt.setDate(14, Date.valueOf(prod.getDataCadastro()));
            
            int rowsAffected = stmt.executeUpdate();
            return rowsAffected > 0;
        }catch(SQLException ex){
            System.out.println("Erro SQL: " + ex);
            return false;
        } finally {
            try {
                if (stmt != null) stmt.close();
                if (conn != null) conn.close();
            } catch (SQLException ex) {
                System.out.println("Erro ao fechar conexão: " + ex);
            }
        }
    }
    
    // READ - Consultar todos os produtos
    public List<Produtos> consultarGeral() throws ClassNotFoundException{
        List<Produtos> lista = new ArrayList<>();
        
        Connection conn = null;
        Statement stmt = null;
        ResultSet rs = null;
        try{
            conn = ConectaBanco.conectar();
            stmt = conn.createStatement();
            String sql = "SELECT * FROM produtos ORDER BY nome";
            rs = stmt.executeQuery(sql);
            
            while (rs.next()){
                Produtos prod = criarProdutoDoResultSet(rs);
                lista.add(prod);
            }
            return lista;
        }catch(SQLException ex){
            System.out.println("Erro SQL: " + ex);
            return null;
        } finally {
            try {
                if (rs != null) rs.close();
                if (stmt != null) stmt.close();
                if (conn != null) conn.close();
            } catch (SQLException ex) {
                System.out.println("Erro ao fechar conexão: " + ex);
            }
        }        
    }
    
    // READ - Consultar por ID
    public Produtos consultarPorId(int id) throws ClassNotFoundException{
        Connection conn = null;
        PreparedStatement stmt = null;
        ResultSet rs = null;
        try{
            conn = ConectaBanco.conectar();
            stmt = conn.prepareStatement("SELECT * FROM produtos WHERE id = ?");
            stmt.setInt(1, id);
            rs = stmt.executeQuery();
            
            if(rs.next()){ 
                Produtos prod = criarProdutoDoResultSet(rs);
                return prod;
            } else {
                return null;                               
            }
        }catch(SQLException ex){
            System.out.println("Erro SQL: " + ex);
            return null;
        } finally {
            try {
                if (rs != null) rs.close();
                if (stmt != null) stmt.close();
                if (conn != null) conn.close();
            } catch (SQLException ex) {
                System.out.println("Erro ao fechar conexão: " + ex);
            }
        }        
    }
    
    // READ - Consultar por nome (busca parcial)
    public List<Produtos> consultarPorNome(String nome) throws ClassNotFoundException{
        List<Produtos> lista = new ArrayList<>();
        Connection conn = null;
        PreparedStatement stmt = null;
        ResultSet rs = null;
        try{
            conn = ConectaBanco.conectar();
            stmt = conn.prepareStatement("SELECT * FROM produtos WHERE nome LIKE ? ORDER BY nome");
            stmt.setString(1, "%" + nome + "%");
            rs = stmt.executeQuery();
            
            while(rs.next()){ 
                Produtos prod = criarProdutoDoResultSet(rs);
                lista.add(prod);
            }
            return lista;
        }catch(SQLException ex){
            System.out.println("Erro SQL: " + ex);
            return null;
        } finally {
            try {
                if (rs != null) rs.close();
                if (stmt != null) stmt.close();
                if (conn != null) conn.close();
            } catch (SQLException ex) {
                System.out.println("Erro ao fechar conexão: " + ex);
            }
        }        
    }
    
    // READ - Consultar por categoria
    public List<Produtos> consultarPorCategoria(String categoria) throws ClassNotFoundException{
        List<Produtos> lista = new ArrayList<>();
        Connection conn = null;
        PreparedStatement stmt = null;
        ResultSet rs = null;
        try{
            conn = ConectaBanco.conectar();
            stmt = conn.prepareStatement("SELECT * FROM produtos WHERE categoria = ? ORDER BY nome");
            stmt.setString(1, categoria);
            rs = stmt.executeQuery();
            
            while(rs.next()){ 
                Produtos prod = criarProdutoDoResultSet(rs);
                lista.add(prod);
            }
            return lista;
        }catch(SQLException ex){
            System.out.println("Erro SQL: " + ex);
            return null;
        } finally {
            try {
                if (rs != null) rs.close();
                if (stmt != null) stmt.close();
                if (conn != null) conn.close();
            } catch (SQLException ex) {
                System.out.println("Erro ao fechar conexão: " + ex);
            }
        }        
    }
    
    // UPDATE - Atualizar produto
    public boolean atualizar(Produtos prod) throws ClassNotFoundException{
        Connection conn = null;
        PreparedStatement stmt = null;
        try{
            conn = ConectaBanco.conectar();
            stmt = conn.prepareStatement(
                "UPDATE produtos SET nome=?, descricao=?, preco=?, categoria=?, marca=?, " +
                "codigo_barras=?, peso=?, dimensoes=?, fornecedor=?, data_validade=?, " +
                "status=?, estoque_minimo=?, quantidade_estoque=? WHERE id=?"
            );
            
            stmt.setString(1, prod.getNome());
            stmt.setString(2, prod.getDescricao());
            stmt.setDouble(3, prod.getPreco());
            stmt.setString(4, prod.getCategoria());
            stmt.setString(5, prod.getMarca());
            stmt.setString(6, prod.getCodigoBarras());
            stmt.setDouble(7, prod.getPeso());
            stmt.setString(8, prod.getDimensoes());
            stmt.setString(9, prod.getFornecedor());
            stmt.setDate(10, prod.getDataValidade() != null ? Date.valueOf(prod.getDataValidade()) : null);
            stmt.setString(11, prod.getStatus());
            stmt.setInt(12, prod.getEstoqueMinimo());
            stmt.setInt(13, prod.getQuantidadeEstoque());
            stmt.setInt(14, prod.getId());
            
            int rowsAffected = stmt.executeUpdate();
            return rowsAffected > 0;
        }catch(SQLException ex){
            System.out.println("Erro SQL: " + ex);
            return false;
        } finally {
            try {
                if (stmt != null) stmt.close();
                if (conn != null) conn.close();
            } catch (SQLException ex) {
                System.out.println("Erro ao fechar conexão: " + ex);
            }
        }
    }
    
    // DELETE - Excluir produto
    public boolean excluir(int id) throws ClassNotFoundException{
        Connection conn = null;
        PreparedStatement stmt = null;
        try{
            conn = ConectaBanco.conectar();
            stmt = conn.prepareStatement("DELETE FROM produtos WHERE id = ?");
            stmt.setInt(1, id);
            
            int rowsAffected = stmt.executeUpdate();
            return rowsAffected > 0;
        }catch(SQLException ex){
            System.out.println("Erro SQL: " + ex);
            return false;
        } finally {
            try {
                if (stmt != null) stmt.close();
                if (conn != null) conn.close();
            } catch (SQLException ex) {
                System.out.println("Erro ao fechar conexão: " + ex);
            }
        }
    }
    
    // Método auxiliar para criar objeto Produtos a partir do ResultSet
    private Produtos criarProdutoDoResultSet(ResultSet rs) throws SQLException {
        Produtos prod = new Produtos();
        prod.setId(rs.getInt("id"));
        prod.setNome(rs.getString("nome"));
        prod.setDescricao(rs.getString("descricao"));
        prod.setPreco(rs.getDouble("preco"));
        prod.setCategoria(rs.getString("categoria"));
        prod.setMarca(rs.getString("marca"));
        prod.setCodigoBarras(rs.getString("codigo_barras"));
        
        // Tratar valores nulos para peso
        double peso = rs.getDouble("peso");
        if (!rs.wasNull()) {
            prod.setPeso(peso);
        }
        
        prod.setDimensoes(rs.getString("dimensoes"));
        prod.setFornecedor(rs.getString("fornecedor"));
        
        Date dataValidade = rs.getDate("data_validade");
        if (dataValidade != null) {
            prod.setDataValidade(dataValidade.toLocalDate());
        }
        
        prod.setStatus(rs.getString("status"));
        prod.setEstoqueMinimo(rs.getInt("estoque_minimo"));
        prod.setQuantidadeEstoque(rs.getInt("quantidade_estoque"));
        
        Date dataCadastro = rs.getDate("data_cadastro");
        if (dataCadastro != null) {
            prod.setDataCadastro(dataCadastro.toLocalDate());
        }
        
        return prod;
    }
    
    // Métodos de compatibilidade com código antigo
    public boolean cadastrar(Produtos prod, boolean compatibilidade) throws ClassNotFoundException{    
        return cadastrar(prod);
    }
    
    public List<Produtos> consultar_geral() throws ClassNotFoundException{
        return consultarGeral();
    }
    
    public Produtos consultar_id(Produtos p_prod) throws ClassNotFoundException{
        return consultarPorId(p_prod.getId());
    }
    
    public Produtos consultar_nome(Produtos p_prod) throws ClassNotFoundException{
        List<Produtos> lista = consultarPorNome(p_prod.getNome());
        return lista != null && !lista.isEmpty() ? lista.get(0) : null;
    }
}
