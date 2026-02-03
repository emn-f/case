/*
 Navicat Premium Data Transfer

 Source Server         : MYSQL80_3306
 Source Server Type    : MySQL
 Source Server Version : 80034
 Source Host           : localhost:3306
 Source Schema         : logitrans_legacy

 Target Server Type    : MySQL
 Target Server Version : 80034
 File Encoding         : 65001

 Date: 03/02/2026 20:17:32
*/

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- ----------------------------
-- Table structure for clientes_legacy
-- ----------------------------
DROP TABLE IF EXISTS `clientes_legacy`;
CREATE TABLE `clientes_legacy`  (
  `id_cliente` int NOT NULL AUTO_INCREMENT,
  `nome` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `cpf_cnpj` varchar(32) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `email` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `telefone` varchar(64) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `endereco` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `cidade` varchar(120) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `estado` varchar(16) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `data_cadastro` varchar(32) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `status` varchar(32) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `ultima_atualizacao` varchar(32) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  PRIMARY KEY (`id_cliente`) USING BTREE,
  INDEX `idx_doc`(`cpf_cnpj`) USING BTREE,
  INDEX `idx_email`(`email`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 20 CHARACTER SET = latin1 COLLATE = latin1_swedish_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of clientes_legacy
-- ----------------------------
INSERT INTO `clientes_legacy` VALUES (1, 'JoÃ£o da Silva', '123.456.789-09', 'joao.silva@gmail.com', '(71) 99999-0001', 'Rua A, 10', 'Salvador', 'BA', '2023-01-15', 'ATIVO', '2025-12-01 10:30:00');
INSERT INTO `clientes_legacy` VALUES (2, 'Maria  Souza', '12345678909', 'maria.souza@gmail.com', '71999990002', 'Av. Central, 200', 'Salvador', 'Bahia', '15/01/2023', 'ativo', '01/12/2025 10:31');
INSERT INTO `clientes_legacy` VALUES (3, 'Maria de Souza', '123.456.789-09', 'maria.souza@', '71 99999-0002', 'Av Central, 200', 'Salvador', 'BA', '2023/01/15', 'A', '2025-12-01T10:31:00');
INSERT INTO `clientes_legacy` VALUES (4, 'Empresa ACME LTDA', '12.345.678/0001-90', 'contato@acme.com.br', '(11) 3333-4444', 'Rua Industrial, 500', 'SÃ£o Paulo', 'SP', '2022-11-05', '1', '2025-10-20 08:12:02');
INSERT INTO `clientes_legacy` VALUES (5, 'Fulano de Tal', '00000000000', NULL, NULL, 'Rua Sem Nome, s/n', 'Camaçari', 'BA', '2021-02-30', 'ATIVO', '2024-01-01 00:00:00');
INSERT INTO `clientes_legacy` VALUES (6, 'Beltrano', '98765432100', 'beltrano.gmail.com', '(71) 98888-7777', 'Travessa B, 45', 'Lauro de Freitas', 'BA', '2020-07-20', 'INATIVO', '2020-07-21');
INSERT INTO `clientes_legacy` VALUES (7, 'Ana FranÃ§a', '111.222.333-44', 'ana.franca@gmail.com', '71-97777-6666', 'Rua C, 100', 'Salvador', 'ba', '', '0', '2025-06-10 09:00:00');
INSERT INTO `clientes_legacy` VALUES (8, 'Transportes Ponto Certo', '12345678000190', 'financeiro@pontocerto.com', '+55 71 4000-1234', 'Rodovia BR-324, Km 12', 'Feira de Santana', 'BA', '2019-03-10', 'ATIVO', '2025-11-11 11:11:11');
INSERT INTO `clientes_legacy` VALUES (9, NULL, '22233344455', 'sem.nome@exemplo.com', '71912345678', 'Endereço Desconhecido', 'Salvador', 'BA', '2018-12-01', 'ATIVO', '2019-01-01');
INSERT INTO `clientes_legacy` VALUES (10, 'Carlos Alberto', '33344455566', 'duplicado@email.com', '71 90000-0000', 'Rua D, 22', 'Salvador', 'BA', '2017-01-01', 'INATIVO', '2025-01-01 12:00:00');
INSERT INTO `clientes_legacy` VALUES (11, 'Carla Alberto', '44455566677', 'duplicado@email.com', '71 90000-0001', 'Rua D, 23', 'Salvador', 'BA', '2017-01-02', 'ATIVO', '2025-01-02 12:00:00');
INSERT INTO `clientes_legacy` VALUES (12, 'Teste CPF', 'ABC123', 'teste@exemplo.com', NULL, NULL, 'Salvador', 'BA', '2016-05-05', 'ATIVO', '2016-05-06');
INSERT INTO `clientes_legacy` VALUES (13, ' Rodrigo Lima ', '555.666.777-88', 'rodrigo.lima@gmail.com', '(71)99999-1234', 'Rua E, 9', 'Camaçari', 'BA', '05/05/2016', ' AtIvO ', '2016-06-01 10:00:00');
INSERT INTO `clientes_legacy` VALUES (14, 'Epoch User', '66677788899', 'epoch@exemplo.com', '71900001111', 'Rua F, 1', 'Salvador', 'BA', '1462406400', 'ATIVO', '1462492800');
INSERT INTO `clientes_legacy` VALUES (15, 'CNPJ Errado', '12.345.678/0001', 'cnpj@errado.com', '1133334444', 'Rua G, 7', 'Sao Paulo', 'SP', '2024-09-01', 'ATIVO', '2024-09-02');
INSERT INTO `clientes_legacy` VALUES (16, 'Email Com Espaço', '77788899900', ' email@exemplo.com ', '71 98888-0000', 'Rua H, 8', 'Salvador', 'BA', '2025-12-31', 'ATIVO', '2026-01-01 00:00:01');
INSERT INTO `clientes_legacy` VALUES (17, 'Sem Local', '88899900011', 'semlocal@exemplo.com', '71 97777-0000', 'Rua I, 9', NULL, NULL, '2023-10-10', 'INATIVO', '2023-10-11');
INSERT INTO `clientes_legacy` VALUES (18, 'Status Estranho', '99900011122', 'status@exemplo.com', '71 96666-0000', 'Rua J, 10', 'Salvador', 'BA', '2022-02-02', 'PENDENTE', '2022-02-03');
INSERT INTO `clientes_legacy` VALUES (19, 'ACME LTDA (duplicado)', '12345678000190', 'contato2@acme.com.br', '(11) 3333-4444', 'Rua Industrial, 501', 'SÃ£o Paulo', 'SP', '2022-11-06', '1', '2025-10-21 08:12:02');

SET FOREIGN_KEY_CHECKS = 1;
