use livraria_garutti;
go

create table Autor(
	id int  identity (1,1) not null,
	nomeCompleto varchar(100) not null,
	nacionalidade varchar(50),

	constraint pk_autor primary key (id),
);

create table Livro(
	isbn int not null,
	titulo varchar(100) not null,
	editora varchar(50),
	anoPublicacao int,
	qntDisponivel int,

	constraint pk_livro primary key (isbn),
	constraint chk_qntLivro check (qntDisponivel >= 0)
);

create table autor_livro(
	isbn int not null,
	id_autor int not null,

	constraint pk_autor_livro primary key(isbn, id_autor),
	constraint fk_autor_livro_autor foreign key (id_autor) references autor(id),
	constraint fk_isbn_livro foreign key (isbn) references livro(isbn)
);

create table usuario(
	cpf char(11) not null,
	nome varchar(100) not null,
	email varchar(150) not null,
	dataCadastro date default CURRENT_TIMESTAMP

	constraint pk_usuario primary key (cpf),
	constraint chk_dataCadastro check (dataCadastro = CURRENT_TIMESTAMP)
);

create table usuario_fone(
	cpf char(11) not null,
	fone varchar(11) not null,
	tipo varchar(20),

	constraint pk_usuario_fone primary key (cpf, fone),
	constraint fk_cpf_usuario foreign key (cpf) references usuario(cpf)
);

create table emprestimo(
	id_emprestimo int identity(1,1) not null,
	isbn int not null,
	cpf char(11) not null,
	dataEmprestimo date default CURRENT_TIMESTAMP,
	dataPrevistaDevolucao date default dateadd(day,7,CURRENT_TIMESTAMP),
	dataRealDevolucao date,
	situacao varchar(15) default 'Ativo',
	
	constraint pk_emprestimo primary key (id_emprestimo),
	constraint fk_emprestimo_livro foreign key (isbn) references livro(isbn),
	constraint fk_emprestimo_usuario foreign key (cpf) references usuario(cpf),
	constraint chk_data_devolucao check (dataPrevistaDevolucao = dateadd(day,7,dataEmprestimo)),
	constraint chk_data_emprestimo check (dataEmprestimo = CURRENT_TIMESTAMP),
	constraint chk_situacao check (situacao like 'Ativo' or situacao like 'Devolvido' or situacao like 'Atrasado')
);

insert into autor (nomeCompleto, nacionalidade) values
('Edson arandes Nacimento', 'Brasileiro'), -- 1
('Neymar da silva santos junior', 'Extraterrestre'), -- 2
('Mario encanador da silva', 'Italiano'), -- 3
('Anderson silva', 'Brasileiro') -- 4

select * from autor

insert into livro (isbn, titulo, editora, anoPublicacao, qntDisponivel) values
(123, 'A morte de ivan ilith', 'Chapecoense', 2015, 20),
(231, 'Introducao a objetos com c#', 'São Paulo', 2026, 30),
(333, 'Mortal kombat X', '5by5', 2026, 50),
(757, 'Treinamento 5by5', 'TOTVS', 2019, 10),
(157, 'O principe que não virou rei', 'NJ', 2020, 20)

select * from livro;

insert into autor_livro values
(123, 1),
(123, 2),
(231, 2),
(231, 3),
(333, 2),
(757, 4),
(157, 2)

select l.titulo as 'Livro', a.nomeCompleto as 'Autor'
from autor_livro al
left join autor a on a.id = al.id_autor
right join livro l on l.isbn = al.isbn

insert into usuario (cpf,nome, email) values 
('11111111111', 'Joao paulo', 'JOTAPE@gmail.com'),
('22222222222', 'Vorcaro', 'Vorcaro@gmail.com'),
('33333333333', 'Tony cross', 'AtonyCross@gmail.com'),
('44444444444', 'Jeferson douglas', 'JOTAF@gmail.com')
