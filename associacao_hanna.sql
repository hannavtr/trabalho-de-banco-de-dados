-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Tempo de geração: 05/09/2025 às 17:27
-- Versão do servidor: 10.4.32-MariaDB
-- Versão do PHP: 8.0.30

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Banco de dados: `associacao_hanna`
--

-- --------------------------------------------------------

--
-- Estrutura para tabela `associados`
--

CREATE TABLE `associados` (
  `id_associado` int(11) NOT NULL,
  `nome_completo` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `cpf` varchar(11) NOT NULL,
  `cidade` varchar(255) NOT NULL,
  `comunidade` varchar(255) NOT NULL,
  `cep` varchar(8) NOT NULL,
  `data_associado` date NOT NULL,
  `telefone` varchar(15) NOT NULL,
  `profissao` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `associados`
--

INSERT INTO `associados` (`id_associado`, `nome_completo`, `email`, `cpf`, `cidade`, `comunidade`, `cep`, `data_associado`, `telefone`, `profissao`) VALUES
(1, 'Hanna Vitoria Rodrigues Santos', 'hanna12345@gmail.com', '190.489.969', 'belo horizonte', 'campos gerais', '23465000', '2025-08-18', '3499897969', 'médica'),
(2, 'Francielle Gonçalves Ferreira', 'francielle8765@gmail.com', '98789767887', 'Montes Claros', 'Indepedência', '96575478', '2025-09-05', '389999999', 'trabalhador rural'),
(3, 'giovana Ferreira Santos', 'giovanaferreira@gmail.com', '34567890890', 'Sao Paulo', 'renançensa', '27654321', '2025-09-05', '1198765432', 'gari'),
(4, 'Loah silva santos', 'loah789@gmail.com', '09876543212', 'espiríto santo', 'geraldo', '87645390', '2025-09-05', '3198765078', 'biologo'),
(5, 'evelyn queiroz lopes', 'queirozevelyn@gmail.com', '12376589076', 'Mato Grosso', 'alterosa', '43276590', '2025-09-05', '1498067543', 'psicologa');

-- --------------------------------------------------------

--
-- Estrutura para tabela `contribuicao`
--

CREATE TABLE `contribuicao` (
  `id_contribuicao` int(11) NOT NULL,
  `data_vencimento` date NOT NULL,
  `valor_pago` float NOT NULL,
  `mes_referencia` varchar(50) NOT NULL,
  `pedencia` varchar(255) NOT NULL,
  `data_pagamento` date NOT NULL,
  `STATUS` varchar(255) NOT NULL,
  `id_associado` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `contribuicao`
--

INSERT INTO `contribuicao` (`id_contribuicao`, `data_vencimento`, `valor_pago`, `mes_referencia`, `pedencia`, `data_pagamento`, `STATUS`, `id_associado`) VALUES
(1, '2025-09-05', 234, 'setembro', 'nao existe', '0000-00-00', 'pago', 1),
(2, '2025-09-05', 67, 'setembro', 'nao existe', '0000-00-00', 'pago', 2),
(3, '2025-09-05', 54, 'setembro', 'nao existe', '0000-00-00', 'pago', 3),
(4, '2025-09-05', 90, 'setembro', 'nao existe', '0000-00-00', 'pago', 4),
(5, '2025-09-05', 67, 'setembro', 'nao existe', '0000-00-00', 'pago', 5);

--
-- Índices para tabelas despejadas
--

--
-- Índices de tabela `associados`
--
ALTER TABLE `associados`
  ADD PRIMARY KEY (`id_associado`);

--
-- Índices de tabela `contribuicao`
--
ALTER TABLE `contribuicao`
  ADD PRIMARY KEY (`id_contribuicao`),
  ADD KEY `id_associado` (`id_associado`);

--
-- Restrições para tabelas despejadas
--

--
-- Restrições para tabelas `contribuicao`
--
ALTER TABLE `contribuicao`
  ADD CONSTRAINT `contribuicao_ibfk_1` FOREIGN KEY (`id_associado`) REFERENCES `associados` (`id_associado`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
