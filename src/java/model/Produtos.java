/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package model;

import java.time.LocalDate;

/** @author Felipe Soeiro Lopes
 * Data: 04/10/2025
 */
public class Produtos {
    //Atributos
    private int id;
    private String nome;
    private String descricao;
    private double preco;
    private String categoria;
    private String marca;
    private String codigoBarras;
    private double peso;
    private String dimensoes;
    private String fornecedor;
    private LocalDate dataValidade;
    private String status;
    private int estoqueMinimo;
    private int quantidadeEstoque;
    private LocalDate dataCadastro;
    
    //Construtores
    public Produtos() {
        this.dataCadastro = LocalDate.now();
        this.status = "ATIVO";
    }
    
    public Produtos(String nome, String descricao, double preco, String categoria, 
                   String marca, String codigoBarras, double peso, String dimensoes, 
                   String fornecedor, LocalDate dataValidade, int estoqueMinimo, 
                   int quantidadeEstoque) {
        this();
        this.nome = nome;
        this.descricao = descricao;
        this.preco = preco;
        this.categoria = categoria;
        this.marca = marca;
        this.codigoBarras = codigoBarras;
        this.peso = peso;
        this.dimensoes = dimensoes;
        this.fornecedor = fornecedor;
        this.dataValidade = dataValidade;
        this.estoqueMinimo = estoqueMinimo;
        this.quantidadeEstoque = quantidadeEstoque;
    }
    
    //Getters e Setters
    public int getId() {
        return id;
    }
    
    public void setId(int id) {
        this.id = id;
    }
    
    public String getNome() {
        return nome;
    }
    
    public void setNome(String nome) {
        this.nome = nome;
    }
    
    public String getDescricao() {
        return descricao;
    }
    
    public void setDescricao(String descricao) {
        this.descricao = descricao;
    }
    
    public double getPreco() {
        return preco;
    }
    
    public void setPreco(double preco) {
        this.preco = preco;
    }
    
    public String getCategoria() {
        return categoria;
    }
    
    public void setCategoria(String categoria) {
        this.categoria = categoria;
    }
    
    public String getMarca() {
        return marca;
    }
    
    public void setMarca(String marca) {
        this.marca = marca;
    }
    
    public String getCodigoBarras() {
        return codigoBarras;
    }
    
    public void setCodigoBarras(String codigoBarras) {
        this.codigoBarras = codigoBarras;
    }
    
    public double getPeso() {
        return peso;
    }
    
    public void setPeso(double peso) {
        this.peso = peso;
    }
    
    public String getDimensoes() {
        return dimensoes;
    }
    
    public void setDimensoes(String dimensoes) {
        this.dimensoes = dimensoes;
    }
    
    public String getFornecedor() {
        return fornecedor;
    }
    
    public void setFornecedor(String fornecedor) {
        this.fornecedor = fornecedor;
    }
    
    public LocalDate getDataValidade() {
        return dataValidade;
    }
    
    public void setDataValidade(LocalDate dataValidade) {
        this.dataValidade = dataValidade;
    }
    
    public String getStatus() {
        return status;
    }
    
    public void setStatus(String status) {
        this.status = status;
    }
    
    public int getEstoqueMinimo() {
        return estoqueMinimo;
    }
    
    public void setEstoqueMinimo(int estoqueMinimo) {
        this.estoqueMinimo = estoqueMinimo;
    }
    
    public int getQuantidadeEstoque() {
        return quantidadeEstoque;
    }
    
    public void setQuantidadeEstoque(int quantidadeEstoque) {
        this.quantidadeEstoque = quantidadeEstoque;
    }
    
    public LocalDate getDataCadastro() {
        return dataCadastro;
    }
    
    public void setDataCadastro(LocalDate dataCadastro) {
        this.dataCadastro = dataCadastro;
    }
    
    //Métodos auxiliares para compatibilidade com código antigo
    public float getValor() {
        return (float) this.preco;
    }
    
    public void setValor(float valor) {
        this.preco = valor;
    }
    
    public int getQtd() {
        return this.quantidadeEstoque;
    }
    
    public void setQtd(int qtd) {
        this.quantidadeEstoque = qtd;
    }
    
    @Override
    public String toString() {
        return "Produtos{" +
                "id=" + id +
                ", nome='" + nome + '\'' +
                ", preco=" + preco +
                ", categoria='" + categoria + '\'' +
                ", marca='" + marca + '\'' +
                ", quantidadeEstoque=" + quantidadeEstoque +
                '}';
    }
}
