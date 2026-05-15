CREATE DATABASE EmpresaDB;

USE EmpresaDB;

CREATE TABLE Departamento (
Id INT PRIMARY KEY IDENTITY (1,1),
nome Varchar (100) NOT NULL UNIQUE, 
DataCriacao DATE

);

CREATE TABLE Funcionarios ( 
Id INT PRIMARY KEY IDENTITY (1,1), 
nome VARCHAR (100) NOT NULL, 
Email VARCHAR (100) UNIQUE, 
Salario DECIMAL (10,2),
DataAdmissao DATE,
IdDepartamento INT,

CONSTRAINT FK_Funcionarios_Departamento
FOREIGN KEY (IdDepartamento) 
REFERENCES Departamento(Id)
);

	CREATE TABLE Projetos (
	Id INT PRIMARY KEY IDENTITY(1,1),
	Nome VARCHAR(100) NOT NULL, 
	Orcamento DECIMAL(10,2), 
	DataInicio DATE, 
	DataFim DATE
	);

