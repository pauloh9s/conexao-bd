INSERT INTO Usuario (Id_Usuario, Nome, CPF_CNPJ, Data_Nascimento, Email, Senha, Telefone, Endereco, Perfil) VALUES
(1, 'Maria Souza',      '11122233344',    '1995-03-14', 'maria@email.com',   'senha123', '88999990001', 'Rua das Flores, 120, Centro, Quixada',       'Adotante'),
(2, 'Joao Pereira',     '22233344455',    '1990-07-22', 'joao@email.com',    'senha123', '88999990002', 'Av. Jose de Queiroz, 45, Planalto, Quixada', 'Adotante'),
(3, 'Ana Lima',         '33344455566',    '1988-11-05', 'ana@email.com',     'senha123', '88999990003', 'Rua Sao Paulo, 300, Campo Velho, Quixada',   'Protetor/ONG'),
(4, 'ONG Patas Amigas', '12345678000199', NULL,         'contato@patas.org', 'senha123', '88999990004', 'Rua Nova, 10, Centro, Quixada',              'Protetor/ONG'),
(5, 'Carlos Admin',     '44455566677',    '1985-01-30', 'admin@email.com',   'senha123', '88999990005', 'Rua da Paz, 77, Centro, Quixada',           'Administrador');

INSERT INTO Animal (Id_Animal, Nome, Especie, Sexo, Porte, Idade, Foto, Situacao, Id_Responsavel) VALUES
(1, 'Rex',  'Cao',  'Macho', 'Medio',   3,    'fotos/rex.jpg',  'Disponivel',            3),
(2, 'Mia',  'Gato', 'Femea', 'Pequeno', 2,    'fotos/mia.jpg',  'Disponivel',            3),
(3, 'Thor', 'Cao',  'Macho', 'Grande',  5,    'fotos/thor.jpg', 'Em processo de adocao', 4),
(4, 'Luna', 'Cao',  'Femea', 'Pequeno', 1,    'fotos/luna.jpg', 'Adotado',               1),
(5, 'Mel',  'Gato', 'Femea', 'Pequeno', NULL, 'fotos/mel.jpg',  'Disponivel',            4),
(6, 'Bob',  'Cao',  'Macho', 'Medio',   4,    'fotos/bob.jpg',  'Adotado',               2);

INSERT INTO Solicitacao (Id_Solicitacao, Data, Situacao, Data_Entrega, Id_Animal, Id_Usuario) VALUES
(1, '2026-10-01', 'Aprovada', '2026-10-10', 4, 1),
(2, '2026-10-05', 'Aprovada', '2026-10-15', 6, 2),
(3, '2026-11-20', 'Aprovada', NULL,         3, 1),
(4, '2026-11-25', 'Pendente', NULL,         1, 2),
(5, '2026-11-28', 'Pendente', NULL,         2, 1),
(6, '2026-10-02', 'Recusada', NULL,         4, 2);

INSERT INTO Acompanhamento (Id_Acompanhamento, Data, Relato, Condicao, Id_Solicitacao) VALUES
(1, '2026-10-20', 'Luna se adaptou bem a casa e esta comendo normalmente.', 'Boa',            1),
(2, '2026-11-10', 'Luna esta brincando e ganhou peso.',                     'Boa',            1),
(3, '2026-10-30', 'Bob esta ansioso e late muito a noite.',                 'Requer atencao', 2);

INSERT INTO Registro_Saude (Id_Registro, Tipo, Descricao, Data, Proximo_Retorno, Id_Animal) VALUES
(1, 'Vacina',       'Antirrabica',                      '2026-08-10', '2027-08-10', 1),
(2, 'Vermifugacao', 'Vermifugo oral',                   '2026-09-05', '2026-12-05', 2),
(3, 'Castracao',    'Cirurgia realizada sem problemas', '2026-09-20', NULL,         3),
(4, 'Consulta',     'Check-up geral antes da adocao',   '2026-09-25', NULL,         4),
(5, 'Tratamento',   'Antibiotico para infeccao de pele', '2026-11-01', '2026-11-15', 5);

INSERT INTO Denuncia (Id_Denuncia, Tipo, Descricao, Local, Data, Situacao, Id_Usuario) VALUES
(1, 'Abandono',     'Cachorro amarrado sem agua ha dois dias.',   'Rua Sao Jose, 55, Centro',      '2026-11-15', 'Em atendimento', 1),
(2, 'Maus-tratos',  'Vizinho agride o cachorro com frequencia.',  'Rua das Palmeiras, 200, Bairro Novo', '2026-11-22', 'Aberta',    2),
(3, 'Animal ferido','Gato atropelado em frente a praca.',         'Praca Central',                 '2026-11-30', 'Encerrada',      1);

INSERT INTO Anuncio (Id_Anuncio, Tipo, Especie, Caracteristicas, Foto, Local, Data, Contato, Situacao, Id_Usuario) VALUES
(1, 'Perdido',    'Cao',  'Poodle branco, coleira vermelha, atende por Nina.', 'fotos/nina.jpg', 'Bairro Planalto',   '2026-11-18', '88999990002', 'Ativo',    2),
(2, 'Encontrado', 'Gato', 'Gato cinza de olhos verdes, muito dengoso.',        'fotos/gato.jpg', 'Praca Central',     '2026-11-25', '88999990001', 'Ativo',    1),
(3, 'Perdido',    'Cao',  'Vira-lata caramelo com mancha branca no peito.',    NULL,             'Rua Sao Paulo',     '2026-10-28', '88999990003', 'Resolvido', 3);

-- Ajusta os contadores SERIAL, pois os IDs acima foram inseridos manualmente
SELECT setval(pg_get_serial_sequence('usuario', 'id_usuario'), (SELECT MAX(Id_Usuario) FROM Usuario));
SELECT setval(pg_get_serial_sequence('animal', 'id_animal'), (SELECT MAX(Id_Animal) FROM Animal));
SELECT setval(pg_get_serial_sequence('solicitacao', 'id_solicitacao'), (SELECT MAX(Id_Solicitacao) FROM Solicitacao));
SELECT setval(pg_get_serial_sequence('acompanhamento', 'id_acompanhamento'), (SELECT MAX(Id_Acompanhamento) FROM Acompanhamento));
SELECT setval(pg_get_serial_sequence('registro_saude', 'id_registro'), (SELECT MAX(Id_Registro) FROM Registro_Saude));
SELECT setval(pg_get_serial_sequence('denuncia', 'id_denuncia'), (SELECT MAX(Id_Denuncia) FROM Denuncia));
SELECT setval(pg_get_serial_sequence('anuncio', 'id_anuncio'), (SELECT MAX(Id_Anuncio) FROM Anuncio));
