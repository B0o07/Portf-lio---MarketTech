DROP DATABASE IF EXISTS TechMarket;
CREATE DATABASE TechMarket;
USE TechMarket;

DROP TABLE IF EXISTS Contas;
CREATE TABLE Contas (
    id_conta INT AUTO_INCREMENT PRIMARY KEY,
    nome_conta VARCHAR(100) NOT NULL
);

DROP TABLE IF EXISTS Transacoes;
CREATE TABLE Transacoes (
    id_transacao INT AUTO_INCREMENT PRIMARY KEY,
    id_conta INT NOT NULL,
    tipo ENUM('CREDITO','DEBITO') NOT NULL,
    valor DECIMAL(15,2) NOT NULL,
    data_transacao DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (id_conta) REFERENCES Contas(id_conta),
    INDEX idx_conta_data (id_conta, data_transacao)
);

INSERT INTO Contas (nome_conta) VALUES
('João Silva'),
('Maria Oliveira'),
('Carlos Pereira'),
('Ana Souza'),
('Fernanda Lima'),
('Ricardo Santos');

INSERT INTO Transacoes (id_conta, tipo, valor, data_transacao) VALUES
-- Conta 1: João Silva
(1, 'CREDITO', 500.00, '2025-10-01 10:00:00'),
(1, 'DEBITO', 200.00, '2025-10-05 15:00:00'),
(1, 'CREDITO', 300.00, '2025-10-10 09:30:00'),
(1, 'DEBITO', 100.00, '2025-10-15 14:45:00'),
(1, 'CREDITO', 700.00, '2025-10-20 08:00:00'),

-- Conta 2: Maria Oliveira
(2, 'CREDITO', 1000.00, '2025-10-02 12:00:00'),
(2, 'DEBITO', 500.00, '2025-10-07 16:30:00'),
(2, 'CREDITO', 200.00, '2025-10-12 11:00:00'),

-- Conta 3: Carlos Pereira
(3, 'CREDITO', 1200.00, '2025-10-03 09:00:00'),
(3, 'DEBITO', 450.00, '2025-10-06 13:20:00'),
(3, 'CREDITO', 300.00, '2025-10-11 18:00:00'),
(3, 'DEBITO', 150.00, '2025-10-15 10:45:00'),

-- Conta 4: Ana Souza
(4, 'CREDITO', 800.00, '2025-10-02 08:15:00'),
(4, 'DEBITO', 200.00, '2025-10-05 17:30:00'),
(4, 'CREDITO', 600.00, '2025-10-13 09:00:00'),
(4, 'DEBITO', 100.00, '2025-10-18 14:20:00'),

-- Conta 5: Fernanda Lima
(5, 'CREDITO', 1500.00, '2025-10-04 10:00:00'),
(5, 'DEBITO', 700.00, '2025-10-09 16:45:00'),
(5, 'CREDITO', 400.00, '2025-10-14 11:10:00'),
(5, 'DEBITO', 300.00, '2025-10-19 19:30:00'),

-- Conta 6: Ricardo Santos
(6, 'CREDITO', 2000.00, '2025-10-01 09:45:00'),
(6, 'DEBITO', 900.00, '2025-10-06 13:50:00'),
(6, 'CREDITO', 500.00, '2025-10-11 08:30:00'),
(6, 'DEBITO', 250.00, '2025-10-16 15:15:00');

DELIMITER //

DROP procedure if exists EP_ExtratoConta;
CREATE procedure EP_ExtratoConta(
	in p_id_conta INT,
    in p_data_inicio DATE
)

BEGIN
DECLARE saldo_atual DECIMAL(15,2);
    
select sum(case
		when tipo='CREDITO' then valor
		else - valor
		end)
INTO saldo_atual
FROM Transacoes
where id_conta=p_id_conta;

select 
	p_id_conta as 'ID_Conta',
    saldo_atual as 'Saldo_Atual';
    
select 
	id_transacao as 'Id_Trasacao',
    tipo as 'Tipo_Transacao',
    valor as 'Valor_Transacao',
    data_transacao as 'Data_Transacao'
    
FROM Transacoes
where id_conta =p_id_conta
	and data_transacao >= p_data_inicio
order by data_transacao desc
limit 10;

END //

DELIMITER ;

CALL EP_ExtratoConta(1,DATE_SUB(curdate(), interval 30 DAY));
CALL EP_ExtratoConta(2,'2025-10-01');