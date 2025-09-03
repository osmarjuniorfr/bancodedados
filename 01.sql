create database livraria;
use livraria;

create table clientes(cod_cliente int not null, nome varchar(50) not null,
 endereco varchar(100) not null, telefone varchar(14) not null,
 email varchar(50), primary key(cod_cliente));

create table autores(id_autor int not null, nome varchar(50), primary key(id_autor));

create table editoras(id_editora int not null, nome varchar(50), primary key(id_editora));

create table categorias(id_categoria int not null, nome varchar(50), primary key(id_categoria));

create table livros(isbn varchar(20) not null, titulo varchar(50) not null, autor int, editora int,
 categoria int, estoque int, valor decimal(10,2), primary key(isbn),
 foreign key(autor) references autores (id_autor),
 foreign key(editora) references editoras (id_editora),
 foreign key(categoria) references categorias (id_categoria));


create table pedidos(num_pedido int not null, data_hora datetime,
 cod_cliente int not null, primary key(num_pedido),
 foreign key(cod_cliente) references clientes(id_cliente));

create table pedidoslivro(num_pedido int not null, isbn varchar(20) not null,
 qtde int, primary key(num_pedido, isbn), foreign key(num_pedido) references pedidos(num_pedido),
 foreign key(isbn) references livros(isbn));
