USE livraria_garutti;
GO

CREATE PROCEDURE tg_emprestar_livro
	@isbn int,
    @cpf char(11)
AS
BEGIN

    DECLARE @quantidade INT;
    DECLARE @situacao VARCHAR(15);

    SELECT @quantidade = l.qntDisponivel
    FROM livro l
    WHERE l.isbn = @isbn;

    IF (@quantidade <= 0)
    BEGIN
        print('Livro indisponivel para emprestimo!');
        return;
    END;

    SELECT @situacao = e.situacao
    FROM emprestimo e
    WHERE e.cpf = @cpf AND e.situacao = 'Atrasado';

    IF (@situacao = 'Atrasado')
    BEGIN
        print('Usuario contem pelo menos um livro atrasado');
        return;
    END;

    UPDATE livro
    SET qntDisponivel = qntDisponivel - 1
    FROM livro l
    WHERE l.isbn = @isbn;

END;
GO

CREATE TRIGGER tg_data_atrasada
ON emprestimo
AFTER UPDATE
AS
BEGIN

    UPDATE e
    SET situacao = 'Atrasado'
    FROM emprestimo e
    WHERE CURRENT_TIMESTAMP >= dataPrevistaDevolucao  AND
    dataRealDevolucao = NULL;
    
END;
GO

CREATE PROCEDURE sp_devolver_livro
    @cpf CHAR(11),
    @isbn INT
AS
BEGIN

    UPDATE e
    SET situacao = 'Devolvido',
        dataRealDevolucao = CURRENT_TIMESTAMP
    FROM emprestimo e
    WHERE e.cpf = @cpf
    AND e.isbn = @isbn;

    UPDATE livro
    SET qntDisponivel = qntDisponivel + 1
    FROM livro l
    WHERE l.isbn = @isbn;
END;
GO