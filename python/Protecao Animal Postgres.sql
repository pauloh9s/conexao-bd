CREATE TABLE Usuario (
    Id_Usuario      SERIAL PRIMARY KEY,
    Nome            VARCHAR(100) NOT NULL,
    CPF_CNPJ        VARCHAR(14)  NOT NULL UNIQUE,
    Data_Nascimento DATE,
    Email           VARCHAR(100) NOT NULL UNIQUE,
    Senha           VARCHAR(100) NOT NULL,
    Telefone        VARCHAR(20)  NOT NULL,
    Endereco        VARCHAR(200) NOT NULL,
    Perfil          VARCHAR(20)  NOT NULL
);

CREATE TABLE Animal (
    Id_Animal      SERIAL PRIMARY KEY,
    Nome           VARCHAR(100) NOT NULL,
    Especie        VARCHAR(20)  NOT NULL,
    Sexo           VARCHAR(10)  NOT NULL,
    Porte          VARCHAR(10),
    Foto           VARCHAR(255),
    Idade          INT,
    Situacao       VARCHAR(30)  NOT NULL,
    Id_Responsavel INT,
    FOREIGN KEY (Id_Responsavel) REFERENCES Usuario (Id_Usuario)
);

CREATE TABLE Solicitacao (
    Id_Solicitacao SERIAL PRIMARY KEY,
    Data           DATE        NOT NULL,
    Situacao       VARCHAR(20) NOT NULL,
    Data_Entrega   DATE,
    Id_Animal      INT         NOT NULL,
    Id_Usuario     INT         NOT NULL,
    FOREIGN KEY (Id_Animal)  REFERENCES Animal (Id_Animal),
    FOREIGN KEY (Id_Usuario) REFERENCES Usuario (Id_Usuario)
);

CREATE TABLE Acompanhamento (
    Id_Acompanhamento SERIAL PRIMARY KEY,
    Data              DATE         NOT NULL,
    Relato            VARCHAR(500) NOT NULL,
    Condicao          VARCHAR(30)  NOT NULL,
    Id_Solicitacao    INT          NOT NULL,
    FOREIGN KEY (Id_Solicitacao) REFERENCES Solicitacao (Id_Solicitacao)
);

CREATE TABLE Registro_Saude (
    Id_Registro     SERIAL PRIMARY KEY,
    Tipo            VARCHAR(30)  NOT NULL,
    Descricao       VARCHAR(200),
    Data            DATE         NOT NULL,
    Proximo_Retorno DATE,
    Id_Animal       INT          NOT NULL,
    FOREIGN KEY (Id_Animal) REFERENCES Animal (Id_Animal)
);

CREATE TABLE Denuncia (
    Id_Denuncia SERIAL PRIMARY KEY,
    Tipo        VARCHAR(30)  NOT NULL,
    Descricao   VARCHAR(500),
    Local       VARCHAR(200) NOT NULL,
    Data        DATE         NOT NULL,
    Situacao    VARCHAR(20)  NOT NULL,
    Id_Usuario  INT          NOT NULL,
    FOREIGN KEY (Id_Usuario) REFERENCES Usuario (Id_Usuario)
);

CREATE TABLE Anuncio (
    Id_Anuncio      SERIAL PRIMARY KEY,
    Tipo            VARCHAR(20)  NOT NULL,
    Especie         VARCHAR(20)  NOT NULL,
    Caracteristicas VARCHAR(300),
    Foto            VARCHAR(255),
    Local           VARCHAR(200) NOT NULL,
    Data            DATE         NOT NULL,
    Contato         VARCHAR(100) NOT NULL,
    Situacao        VARCHAR(20)  NOT NULL,
    Id_Usuario      INT          NOT NULL,
    FOREIGN KEY (Id_Usuario) REFERENCES Usuario (Id_Usuario)
);
