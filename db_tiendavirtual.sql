-- phpMyAdmin SQL Dump
-- version 5.2.0
-- https://www.phpmyadmin.net/
--
-- Servidor: 127.0.0.1
-- Tiempo de generación: 13-04-2023 a las 19:26:56
-- Versión del servidor: 10.4.27-MariaDB
-- Versión de PHP: 8.1.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de datos: `db_tiendavirtual`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `categoria`
--

CREATE TABLE `categoria` (
  `idcategoria` bigint(20) NOT NULL,
  `nombre` varchar(255) NOT NULL,
  `descripcion` text NOT NULL,
  `portada` varchar(100) NOT NULL,
  `datecreated` datetime NOT NULL DEFAULT current_timestamp(),
  `ruta` varchar(255) NOT NULL,
  `status` int(11) NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_spanish_ci;

--
-- Volcado de datos para la tabla `categoria`
--

INSERT INTO `categoria` (`idcategoria`, `nombre`, `descripcion`, `portada`, `datecreated`, `ruta`, `status`) VALUES
(1, 'Hombre', 'Artículos de moda', 'img_b18d875a0e0910f1b658a6310cbe5932.jpg', '2022-12-23 19:30:30', 'Hombre', 1),
(2, 'Audio y video', 'Lo mejor de la tecnología', 'img_9ef25afeebc94ccc5a92d5583b083f91.jpg', '2022-12-23 19:31:35', 'Audio-y-video', 1),
(3, 'Dama', 'Las mejores prendas para dama', 'img_9f8f088969b58d39b5079edcd5674e37.jpg', '2022-12-23 19:32:19', 'Dama', 1),
(4, 'Bolsos', 'Las mejores marcas', 'img_004ebcdc21e4bc6929cddda3c008feb2.jpg', '2022-12-23 19:33:57', 'Bolsos', 1),
(5, 'Reloj', 'Los mejores calzados', 'img_3b2585ca2492891f23032dcb67d5911a.jpg', '2022-12-23 19:34:54', 'Reloj', 1),
(6, 'Gorras', 'Ideal para ti', 'img_bad7a3b1aab2e210dab7494987804cf4.jpg', '2022-12-23 19:35:13', 'Gorras', 1),
(8, 'prueba', 'prueba', 'img_b2bf68084ade9b5bbbfef5b546d94b03.jpg', '2022-12-29 14:45:55', 'prueba', 1);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `contacto`
--

CREATE TABLE `contacto` (
  `id` bigint(20) NOT NULL,
  `nombre` varchar(200) NOT NULL,
  `email` varchar(200) NOT NULL,
  `mensaje` text NOT NULL,
  `ip` varchar(15) NOT NULL,
  `dispositivo` varchar(25) NOT NULL,
  `useragent` text NOT NULL,
  `datecreated` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_spanish_ci;

--
-- Volcado de datos para la tabla `contacto`
--

INSERT INTO `contacto` (`id`, `nombre`, `email`, `mensaje`, `ip`, `dispositivo`, `useragent`, `datecreated`) VALUES
(1, 'Haminton Mena', 'hmenam@miuniclaretiana.edu.co', 'Hola, este es un sms de prueba', '::1', 'PC', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/108.0.0.0 Safari/537.36 Edg/108.0.1462.54', '2022-12-29 15:01:13');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `detalle_pedido`
--

CREATE TABLE `detalle_pedido` (
  `id` bigint(20) NOT NULL,
  `pedidoid` bigint(20) NOT NULL,
  `productoid` bigint(20) NOT NULL,
  `precio` decimal(11,2) NOT NULL,
  `USD` decimal(11,2) NOT NULL,
  `cantidad` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_spanish_ci;

--
-- Volcado de datos para la tabla `detalle_pedido`
--

INSERT INTO `detalle_pedido` (`id`, `pedidoid`, `productoid`, `precio`, `USD`, `cantidad`) VALUES
(1, 1, 2, '45000.00', '9.52', 1),
(2, 2, 1, '150000.00', '31.71', 1),
(3, 2, 2, '45000.00', '9.52', 1),
(4, 3, 4, '110000.00', '23.18', 1),
(5, 3, 3, '78000.00', '16.44', 1),
(6, 4, 3, '78000.00', '16.44', 2),
(7, 4, 2, '45000.00', '9.52', 1),
(8, 5, 1, '150000.00', '31.71', 1),
(9, 5, 4, '110000.00', '23.18', 1),
(10, 6, 1, '150000.00', '31.71', 1),
(11, 7, 3, '78000.00', '16.44', 1),
(12, 8, 1, '150000.00', '31.71', 1),
(13, 9, 3, '78000.00', '16.44', 2),
(14, 10, 1, '150000.00', '31.71', 1),
(15, 11, 1, '150000.00', '31.71', 1),
(16, 12, 1, '150000.00', '31.71', 1),
(17, 13, 1, '150000.00', '31.71', 1),
(18, 14, 1, '150000.00', '31.71', 1),
(19, 15, 1, '150000.00', '31.71', 1),
(20, 16, 3, '78000.00', '16.44', 1),
(21, 17, 3, '78000.00', '16.44', 1),
(22, 18, 3, '78000.00', '16.44', 1),
(23, 19, 3, '78000.00', '16.44', 1),
(24, 20, 1, '150000.00', '31.71', 1),
(25, 20, 3, '78000.00', '16.44', 1),
(26, 21, 4, '110000.00', '23.18', 1),
(27, 21, 3, '78000.00', '16.44', 1),
(28, 21, 2, '45000.00', '9.52', 2),
(29, 21, 1, '150000.00', '31.71', 1),
(30, 22, 3, '78000.00', '16.44', 1),
(31, 22, 2, '45000.00', '9.52', 1),
(32, 23, 3, '78000.00', '16.44', 1),
(33, 23, 1, '150000.00', '31.71', 1),
(34, 24, 4, '110000.00', '23.18', 1),
(35, 25, 3, '78000.00', '16.44', 1),
(36, 26, 1, '150000.00', '31.71', 1);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `detalle_temp`
--

CREATE TABLE `detalle_temp` (
  `id` bigint(20) NOT NULL,
  `personaid` bigint(20) NOT NULL,
  `productoid` bigint(20) NOT NULL,
  `precio` decimal(11,2) NOT NULL,
  `USD` decimal(11,2) NOT NULL,
  `cantidad` int(11) NOT NULL,
  `transaccionid` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_spanish_ci;

--
-- Volcado de datos para la tabla `detalle_temp`
--

INSERT INTO `detalle_temp` (`id`, `personaid`, `productoid`, `precio`, `USD`, `cantidad`, `transaccionid`) VALUES
(34, 1, 3, '78000.00', '0.00', 1, '2vb2stftt74u2caave9d5dq71i'),
(81, 1, 2, '45000.00', '0.00', 1, 'c2nt4lml925uk991clmef8iu97'),
(120, 1, 2, '45000.00', '0.00', 1, 'jrpc0frd6s6j76c0ade93utgg4'),
(126, 1, 4, '110000.00', '0.00', 1, 'rfgpfh8mrmddfraerq5un4j7p3'),
(149, 1, 2, '45000.00', '0.00', 1, 'ro07j0l9e1k6pg3up2l0iev0pc'),
(155, 1, 2, '45000.00', '0.00', 1, 'bb48gak2emhoh032lq0pl3580f'),
(156, 1, 2, '45000.00', '0.00', 1, 'ic4suirfh0tob4tq0n1p84fruj'),
(160, 1, 2, '45000.00', '0.00', 1, '2t91ehn49l06bq0qc0i4hse3jg'),
(162, 1, 2, '45000.00', '0.00', 1, 'e8dkq30hr672tsl04jcis13j9d'),
(166, 1, 2, '45000.00', '0.00', 1, 'kdqvteekd8ra2r94pv83m7g13t'),
(179, 1, 1, '150000.00', '0.00', 1, '2f1jpapgfrvq3af6sf4h9akbmc'),
(180, 1, 2, '45000.00', '0.00', 1, '2f1jpapgfrvq3af6sf4h9akbmc'),
(181, 3, 4, '110000.00', '0.00', 1, '3cdv76lg8qff8vlt494ophj5mr'),
(182, 3, 3, '78000.00', '0.00', 1, '3cdv76lg8qff8vlt494ophj5mr'),
(354, 3, 4, '110000.00', '0.00', 1, 'i193qifab1hp1rms129l125oq4'),
(355, 3, 3, '78000.00', '0.00', 1, 'i193qifab1hp1rms129l125oq4'),
(356, 3, 2, '45000.00', '0.00', 2, 'i193qifab1hp1rms129l125oq4'),
(357, 3, 1, '150000.00', '0.00', 1, 'i193qifab1hp1rms129l125oq4'),
(369, 3, 1, '150000.00', '0.00', 1, '0t7aagf2aahlrm9guejcantajt');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `empresa`
--

CREATE TABLE `empresa` (
  `id` int(11) NOT NULL,
  `empresa` varchar(100) NOT NULL,
  `direccion` varchar(200) NOT NULL,
  `telefono` varchar(15) NOT NULL,
  `whatsapp` varchar(13) NOT NULL,
  `email_empresa` varchar(50) NOT NULL,
  `email_pedido` varchar(50) NOT NULL,
  `email_suscripcion` varchar(50) NOT NULL,
  `email_contacto` varchar(50) NOT NULL,
  `email_remitente` varchar(50) NOT NULL,
  `web_empresa` varchar(50) DEFAULT NULL,
  `remitente` varchar(50) NOT NULL,
  `descripcion` varchar(200) NOT NULL,
  `nombre_tienda` varchar(50) NOT NULL,
  `costo_evio` decimal(11,2) NOT NULL,
  `costo_envioP` decimal(11,2) NOT NULL,
  `urlpaypal` varchar(100) NOT NULL,
  `idcliente_paypal` varchar(200) NOT NULL,
  `secret_paypal` varchar(200) NOT NULL,
  `Public_Key_mercadopago` varchar(200) NOT NULL,
  `Access_Token_mercadopago` varchar(200) NOT NULL,
  `facebook` varchar(100) NOT NULL,
  `instagram` varchar(100) DEFAULT NULL,
  `linkedin` varchar(100) DEFAULT NULL,
  `twitter` varchar(100) DEFAULT NULL,
  `logo` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_spanish_ci;

--
-- Volcado de datos para la tabla `empresa`
--

INSERT INTO `empresa` (`id`, `empresa`, `direccion`, `telefono`, `whatsapp`, `email_empresa`, `email_pedido`, `email_suscripcion`, `email_contacto`, `email_remitente`, `web_empresa`, `remitente`, `descripcion`, `nombre_tienda`, `costo_evio`, `costo_envioP`, `urlpaypal`, `idcliente_paypal`, `secret_paypal`, `Public_Key_mercadopago`, `Access_Token_mercadopago`, `facebook`, `instagram`, `linkedin`, `twitter`, `logo`) VALUES
(1, 'Tienda online', 'Carrera 12 # 46 - 136, Quibdo-Chocó Colombia', '+(57)3155555555', '+3155555555', 'prueba@outlook.com', 'prueba@outlook.com', 'prueba@gmail.com', 'prueba@hotmail.com', 'no-reply@prueba.com', 'www.prueba.com', 'Tienda Virtual', 'La mejor tienda en línea con artículos de artesanía.', 'TiendaVirtual', '10.00', '47342.52', 'https://api-m.sandbox.paypal.com', 'AZJW8oTwEax_6DzMF3Sb_LX-Yb6xEIVpGTt_-eFrHMGKLP5vE96BSJYNuWsAPv7lkeestaXOQ-2qH0wJ', 'EMJ-Gc3MM3FHqoINWsFk3xwPf_QvpY3qkCgc4DFus4o78W7krUagRkG87vEIEHxGqgCGGmQka2mGkMqc', 'TEST-6f95f31a-de09-4441-aebb-d08520eabd5e', 'TEST-8569958790880393-032118-35a8bd2c6ec45e49a11113cbcd279a95-23627858', 'https://www.facebook.com/THE.BEAUTIFULL.PRETTY', 'https://www.instagram.com', 'https://www.facebook.com', 'https://www.facebook.com', 'img_bc8cf793c5d943d5c79f0a7c9341dd87.jpg');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `imagen`
--

CREATE TABLE `imagen` (
  `id` bigint(20) NOT NULL,
  `productoid` bigint(20) NOT NULL,
  `img` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_spanish_ci;

--
-- Volcado de datos para la tabla `imagen`
--

INSERT INTO `imagen` (`id`, `productoid`, `img`) VALUES
(2, 1, 'pro_004ebcdc21e4bc6929cddda3c008feb2.jpg'),
(3, 1, 'pro_fd848c3419b8581c72c5c1cc6eb42b76.jpg'),
(4, 1, 'pro_3746551c9edb79441ba8024fc90933fa.jpg'),
(5, 2, 'pro_9ef25afeebc94ccc5a92d5583b083f91.jpg'),
(6, 2, 'pro_9129362a57c51203ce2bfc391a2b09ed.jpg'),
(7, 2, 'pro_4af1d310b620c99da69b5737a79477fa.jpg'),
(8, 3, 'pro_9f8f088969b58d39b5079edcd5674e37.jpg'),
(9, 3, 'pro_054a07b367d15fd5cedb1ac4fa54b5e1.jpg'),
(10, 4, 'pro_58a57b67af2994c4c09aa55fe8d0bba4.jpg'),
(11, 4, 'pro_259f3f5229b8ace862c31c5fe3e887ba.jpg'),
(12, 4, 'pro_3b2585ca2492891f23032dcb67d5911a.jpg'),
(13, 4, 'pro_a94168269ff5b7815afe720621120ead.jpg'),
(21, 6, 'pro_d8e27f2a3819c05f76a034b7e4788e8c.jpg'),
(22, 6, 'pro_aa2f09e94d892dc18b4324179a9175c9.jpg'),
(23, 7, 'pro_de85b40bcb35163f74a1f6de3751300e.jpg'),
(24, 7, 'pro_3d8c02ddf7612c1d3e4eb922cb67d22c.jpg'),
(25, 7, 'pro_99e6dfacd992e34450b130a5bed936ba.jpg'),
(26, 7, 'pro_aa2f09e94d892dc18b4324179a9175c9.jpg'),
(27, 7, 'pro_94f351e7cd2ac612823d458762b3a2cc.jpg'),
(28, 8, 'pro_4c022d192242ab8407a3e63aaad48f93.jpg'),
(29, 8, 'pro_77c82e98101bb36badae68d736119027.jpg'),
(30, 8, 'pro_95bd86f0e5175b85a5666878d93e9005.jpg'),
(31, 9, 'pro_9b67909dd5c16d5dd99db680f8c4b266.jpg'),
(32, 9, 'pro_5d8398d24b9fdbebf804b165c1974e97.jpg'),
(33, 10, 'pro_d0f6f93aa1fe2cf3380df99c6ac83d54.jpg'),
(34, 10, 'pro_5c5fa9c55553e8d6fd34cffa931cb7d3.jpg'),
(35, 10, 'pro_44d22c6e3525545c6e4e44521e7f95d4.jpg'),
(36, 11, 'pro_94b52e85bd1ac78e93ab4f38df2766f5.jpg'),
(37, 11, 'pro_e3ede2ad50219ad0ce9d88ca3910f31c.jpg'),
(38, 11, 'pro_42a0bed9c0dfa8af3805b35cff4025f4.jpg'),
(39, 12, 'pro_7793bb6ee15d37bf288502181e08acda.jpg'),
(40, 12, 'pro_184d2eda71c501369cb97d5ae761cbbb.jpg'),
(41, 12, 'pro_d524efeeddf4568e07f00fcbb35f303d.jpg'),
(42, 13, 'pro_1cbac6c0bc73a561dbafb873418cee03.jpg'),
(43, 13, 'pro_94b52e85bd1ac78e93ab4f38df2766f5.jpg');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `modulo`
--

CREATE TABLE `modulo` (
  `idmodulo` bigint(20) NOT NULL,
  `titulo` varchar(50) NOT NULL,
  `descripcion` text NOT NULL,
  `status` int(11) NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_spanish_ci;

--
-- Volcado de datos para la tabla `modulo`
--

INSERT INTO `modulo` (`idmodulo`, `titulo`, `descripcion`, `status`) VALUES
(1, 'Dashboard', 'Dashboard', 1),
(2, 'Usuarios', 'Usuarios del sistema', 1),
(3, 'Clientes', 'Clientes de tienda', 1),
(4, 'Productos', 'Todos los productos', 1),
(5, 'Pedidos', 'Pedidos', 1),
(6, 'Caterogías', 'Caterogías Productos', 1),
(7, 'Suscriptores', 'Suscriptores del sitio web', 1),
(8, 'Contactos', 'Mensajes del formulario contacto', 1),
(9, 'Páginas', 'Páginas del sitio web', 1),
(10, 'Configuracion', 'Configuracion', 1);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `pedido`
--

CREATE TABLE `pedido` (
  `idpedido` bigint(20) NOT NULL,
  `referenciacobro` varchar(255) DEFAULT NULL,
  `idtransaccionpaypal` varchar(255) DEFAULT NULL,
  `datospaypal` text DEFAULT NULL,
  `idtransaccionMercadopago` varchar(50) DEFAULT NULL,
  `datosMercadopago` text DEFAULT NULL,
  `personaid` bigint(20) NOT NULL,
  `fecha` datetime NOT NULL DEFAULT current_timestamp(),
  `costo_envio` decimal(11,2) NOT NULL DEFAULT 0.00,
  `costo_envioP` decimal(11,2) NOT NULL DEFAULT 0.00,
  `monto` decimal(11,2) DEFAULT NULL,
  `tipopagoid` bigint(20) NOT NULL,
  `direccion_envio` text NOT NULL,
  `status` varchar(100) DEFAULT NULL,
  `USD` decimal(11,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_spanish_ci;

--
-- Volcado de datos para la tabla `pedido`
--

INSERT INTO `pedido` (`idpedido`, `referenciacobro`, `idtransaccionpaypal`, `datospaypal`, `idtransaccionMercadopago`, `datosMercadopago`, `personaid`, `fecha`, `costo_envio`, `costo_envioP`, `monto`, `tipopagoid`, `direccion_envio`, `status`, `USD`) VALUES
(1, NULL, NULL, NULL, '1313895501', '1313895501&approved&1313895501&approved&credit_card&8610383562&23627858-2adff656-37d0-45c6-bdfc-24cdf9ac3f15&MCO&aggregator&null', 1, '2023-04-08 14:34:57', '10.00', '47342.52', '92342.52', 3, 'carrera 7 \" 27 - 43, Quibdó-chocó', 'approved', '19.52'),
(2, NULL, NULL, NULL, '1313896349', '1313896349&approved&1313896349&approved&credit_card&8610754074&23627858-54e84aea-3eb9-43a5-b381-abba1f9969d1&MCO&aggregator&null', 1, '2023-04-08 14:58:11', '10.00', '47342.52', '242342.52', 3, 'Carrera 12 #46-136 barrio Buenos Aires, Quibdó-chocó', 'approved', '51.23'),
(3, NULL, '2V854856JL429103A', '{\"id\":\"3UC614625M979001X\",\"intent\":\"CAPTURE\",\"status\":\"COMPLETED\",\"purchase_units\":[{\"reference_id\":\"default\",\"amount\":{\"currency_code\":\"USD\",\"value\":\"49.62\"},\"payee\":{\"email_address\":\"sb-lsvq223179883@business.example.com\",\"merchant_id\":\"3SNJD34DNCM2C\"},\"description\":\"Compra de artículos en Tienda online por USD49.62 \",\"shipping\":{\"name\":{\"full_name\":\"John Doe\"},\"address\":{\"address_line_1\":\"Free Trade Zone\",\"admin_area_2\":\"Bogota\",\"admin_area_1\":\"Bogota\",\"postal_code\":\"110111\",\"country_code\":\"CO\"}},\"payments\":{\"captures\":[{\"id\":\"2V854856JL429103A\",\"status\":\"COMPLETED\",\"amount\":{\"currency_code\":\"USD\",\"value\":\"49.62\"},\"final_capture\":true,\"seller_protection\":{\"status\":\"ELIGIBLE\",\"dispute_categories\":[\"ITEM_NOT_RECEIVED\",\"UNAUTHORIZED_TRANSACTION\"]},\"create_time\":\"2023-04-08T20:15:32Z\",\"update_time\":\"2023-04-08T20:15:32Z\"}]}}],\"payer\":{\"name\":{\"given_name\":\"John\",\"surname\":\"Doe\"},\"email_address\":\"sb-g7wnt23228316@personal.example.com\",\"payer_id\":\"YJ9ESLTY95W2C\",\"address\":{\"country_code\":\"CO\"}},\"create_time\":\"2023-04-08T20:14:45Z\",\"update_time\":\"2023-04-08T20:15:32Z\",\"links\":[{\"href\":\"https://api.sandbox.paypal.com/v2/checkout/orders/3UC614625M979001X\",\"rel\":\"self\",\"method\":\"GET\"}]}', NULL, NULL, 3, '2023-04-08 15:15:33', '10.00', '47342.52', '235342.52', 1, 'carrera 7 \" 27 - 43, Quibdó-chocó', 'Aprobado', '49.62'),
(4, NULL, NULL, NULL, '1313895661', '1313895661&approved&1313895661&approved&credit_card&8610687539&23627858-a8bfdb02-9fff-4bd9-a1b4-d0b5bf0736de&MCO&aggregator&null', 3, '2023-04-08 15:23:15', '10.00', '47342.52', '248342.52', 3, 'carrera 7 \" 27 - 43, Quibdó-chocó', 'Aprobado', '52.40'),
(5, NULL, NULL, NULL, '1312479906', '1312479906&approved&1312479906&approved&credit_card&8615159481&23627858-3d22cdf8-ac5b-451c-9226-05df39ecf4a7&MCO&aggregator&null', 3, '2023-04-08 19:12:51', '10.00', '47342.52', '307342.52', 3, 'Calle 46 Barrio Buenos Aires, 270001', 'Aprobado', '64.89'),
(6, NULL, NULL, NULL, '1312480178', '1312480178&approved&1312480178&approved&credit_card&8617194012&23627858-804e6bf8-e9d8-448e-83db-e51be19a4050&MCO&aggregator&null', 3, '2023-04-08 21:00:19', '10.00', '47342.52', '197342.52', 3, 'Carrera 12 #46-136 barrio Buenos Aires, Quibdó-chocó', 'Aprobado', '41.71'),
(7, NULL, NULL, NULL, '1312480320', '1312480320&approved&1312480320&approved&credit_card&8617155489&23627858-75a57771-e20f-40e8-90a0-f51ef4c33c5f&MCO&aggregator&null', 3, '2023-04-08 21:43:08', '10.00', '47342.52', '125342.52', 3, 'Calle 46 Barrio Buenos Aires, 270001', 'Aprobado', '26.44'),
(8, NULL, NULL, NULL, '1312481168', '1312481168&approved&1312481168&approved&credit_card&8617251217&23627858-c7f7224d-7aa2-42ee-b417-0f9f03230c03&MCO&aggregator&null', 3, '2023-04-08 21:53:12', '10.00', '47342.52', '197342.52', 3, 'carrera 7 \" 27 - 43, Quibdó-chocó', 'Aprobado', '41.71'),
(9, NULL, NULL, NULL, '1312481196', '1312481196&approved&1312481196&approved&credit_card&8617281097&23627858-84b978cb-0cf1-4402-a438-2d8d0b008b98&MCO&aggregator&null', 3, '2023-04-08 21:56:30', '10.00', '47342.52', '203342.52', 3, 'Carrera 12 #46-136 barrio Buenos Aires, Quibdo-choco', 'Aprobado', '42.88'),
(10, NULL, '1YH02357KX607651M', '{\"id\":\"5HP31149F5206280N\",\"intent\":\"CAPTURE\",\"status\":\"COMPLETED\",\"purchase_units\":[{\"reference_id\":\"default\",\"amount\":{\"currency_code\":\"USD\",\"value\":\"41.71\"},\"payee\":{\"email_address\":\"sb-lsvq223179883@business.example.com\",\"merchant_id\":\"3SNJD34DNCM2C\"},\"description\":\"Compra de artículos en Tienda online por USD41.71 \",\"shipping\":{\"name\":{\"full_name\":\"John Doe\"},\"address\":{\"address_line_1\":\"Free Trade Zone\",\"admin_area_2\":\"Bogota\",\"admin_area_1\":\"Bogota\",\"postal_code\":\"110111\",\"country_code\":\"CO\"}},\"payments\":{\"captures\":[{\"id\":\"1YH02357KX607651M\",\"status\":\"COMPLETED\",\"amount\":{\"currency_code\":\"USD\",\"value\":\"41.71\"},\"final_capture\":true,\"seller_protection\":{\"status\":\"ELIGIBLE\",\"dispute_categories\":[\"ITEM_NOT_RECEIVED\",\"UNAUTHORIZED_TRANSACTION\"]},\"create_time\":\"2023-04-09T13:46:41Z\",\"update_time\":\"2023-04-09T13:46:41Z\"}]}}],\"payer\":{\"name\":{\"given_name\":\"John\",\"surname\":\"Doe\"},\"email_address\":\"sb-g7wnt23228316@personal.example.com\",\"payer_id\":\"YJ9ESLTY95W2C\",\"address\":{\"country_code\":\"CO\"}},\"create_time\":\"2023-04-09T13:46:01Z\",\"update_time\":\"2023-04-09T13:46:41Z\",\"links\":[{\"href\":\"https://api.sandbox.paypal.com/v2/checkout/orders/5HP31149F5206280N\",\"rel\":\"self\",\"method\":\"GET\"}]}', NULL, NULL, 3, '2023-04-09 02:04:27', '10.00', '47342.52', '197342.52', 1, 'carrera 7 \" 27 - 43, Quibdó-chocó', 'Aprobado', '41.71'),
(11, NULL, NULL, NULL, '1313906521', '1313906521&approved&1313906521&approved&credit_card&8620144707&23627858-ac6af23e-0104-49d9-a760-e0724903f454&MCO&aggregator&null', 3, '2023-04-09 02:09:25', '10.00', '47342.52', '197342.52', 3, 'Calle 46 Barrio Buenos Aires, Quibdó-chocó', 'Aprobado', '41.71'),
(12, NULL, NULL, NULL, '1312482336', '1312482336&approved&1312482336&approved&credit_card&8620186659&23627858-c5c4ae82-38f5-4b8a-b3b9-b7f8590088ff&MCO&aggregator&null', 3, '2023-04-09 02:12:39', '10.00', '47342.52', '197342.52', 3, 'Carrera 12 #46-136, Quibdó-chocó', 'Aprobado', '41.71'),
(13, NULL, NULL, NULL, '1313906651', '1313906651&approved&1313906651&approved&credit_card&8620745981&23627858-e968d913-90a1-492e-a483-02838c0427e0&MCO&aggregator&null', 3, '2023-04-09 09:35:28', '10.00', '47342.52', '197342.52', 3, 'Carrera 12 #46-136 barrio Buenos Aires, Quibdó-chocó', 'Aprobado', '41.71'),
(14, NULL, NULL, NULL, '1312482718', '1312482718&approved&1312482718&approved&credit_card&8623003558&23627858-1d845b69-6eb7-4fe6-9f12-3cd77cbc2f92&MCO&aggregator&null', 3, '2023-04-09 11:25:41', '10.00', '47342.52', '197342.52', 3, 'carrera 7 \" 27 - 43, Quibdó-chocó', 'Aprobado', '41.71'),
(15, NULL, NULL, NULL, '1312482892', '1312482892&approved&1312482892&approved&credit_card&8623999674&23627858-205e95b1-1bce-4df6-81b3-e4cd324e1125&MCO&aggregator&null', 3, '2023-04-09 12:45:15', '10.00', '47342.52', '197342.52', 3, 'carrera 7 \" 27 - 43, Quibdó-chocó', 'Aprobado', '41.71'),
(16, NULL, NULL, NULL, '1313907215', '1313907215&approved&1313907215&approved&credit_card&8624667027&23627858-ddd84068-df18-4bb5-83c4-89138994e1a0&MCO&aggregator&null', 3, '2023-04-09 14:32:31', '10.00', '47342.52', '125342.52', 3, 'Carrera 12 #46-136 barrio Buenos Aires, Quibdó-chocó', 'Aprobado', '26.44'),
(17, NULL, '1313908265', NULL, '1313908265', '1313908265&approved&1313908265&approved&credit_card&8624961443&23627858-9dd35394-6a67-4118-805e-f2e3bf95b179&MCO&aggregator&null', 3, '2023-04-09 15:00:03', '10.00', '47342.52', '125342.52', 3, 'Carrera 12 #46-136 barrio Buenos Aires, Quibdó-chocó', 'Completo', '26.44'),
(18, NULL, NULL, NULL, '1313907359', '1313907359&approved&1313907359&approved&credit_card&8625021659&23627858-41884758-3fa2-428d-a530-29aa7a2a7302&MCO&aggregator&null', 3, '2023-04-09 15:05:25', '10.00', '47342.52', '125342.52', 3, 'Carrera 12 #46-136 barrio Buenos Aires, Quibdó-chocó', 'Aprobado', '26.44'),
(19, NULL, '1313907461', NULL, '1313907461', '1313907461&approved&1313907461&approved&credit_card&8625879088&23627858-f29b82a0-14ef-4cbc-b147-6ba22d2510f8&MCO&aggregator&null', 3, '2023-04-09 15:38:08', '10.00', '47342.52', '125342.52', 3, 'Carrera 12 #46-136 barrio Buenos Aires, Quibdó-chocó', 'Completo', '26.44'),
(20, NULL, NULL, NULL, '1313909795', '1313909795&approved&1313909795&approved&credit_card&8630053473&23627858-01302cc9-f099-415e-8cbd-aaa17a01bc57&MCO&aggregator&null', 3, '2023-04-09 21:38:08', '10.00', '47342.52', '275342.52', 3, 'Barrio Buenos Aires, 270001', 'Aprobado', '58.15'),
(21, NULL, '1312484046', NULL, '1312484046', '1312484046&approved&1312484046&approved&credit_card&8630219765&23627858-3da0e8b5-ab59-4cb5-834b-003e9b1f3eff&MCO&aggregator&null', 3, '2023-04-09 22:00:18', '10.00', '47342.52', '475342.52', 3, 'Calle 46 Barrio Buenos Aires, Quibdó-chocó', 'Completo', '100.37'),
(22, NULL, NULL, NULL, '1313911883', '1313911883&approved&1313911883&approved&credit_card&8634562187&23627858-be2a8d99-24ca-41c0-9fcc-b2425f421289&MCO&aggregator&null', 3, '2023-04-10 09:13:08', '10.00', '47342.52', '170342.52', 3, 'carrera 7 \" 27 - 43, Quibdó-chocó', 'Aprobado', '35.96'),
(23, NULL, NULL, NULL, '1313915033', '1313915033&approved&1313915033&approved&credit_card&8635825314&23627858-485d2695-81f9-44a1-9cd4-c2ecb0c3998e&MCO&aggregator&null', 3, '2023-04-10 09:23:38', '10.00', '47342.52', '275342.52', 3, 'carrera 7 \" 27 - 43, Quibdó-chocó', 'Aprobado', '58.15'),
(24, NULL, '1312495064', NULL, '1312495064', '1312495064&approved&1312495064&approved&credit_card&8647961569&23627858-4ddf4fa2-4ecc-4c9f-a154-b6b193440974&MCO&aggregator&null', 3, '2023-04-10 18:23:57', '10.00', '47342.52', '157342.52', 3, 'carrera 7 \" 27 - 43, Quibdó-chocó', 'Completo', '33.18'),
(25, NULL, '1313960721', NULL, '1313960721', '1313960721&approved&1313960721&approved&credit_card&8663773835&23627858-921eda05-eb74-48b0-b779-511491b6edd1&MCO&aggregator&null', 3, '2023-04-11 15:44:38', '10.00', '47342.52', '125342.52', 3, 'carrera 7 \" 27 - 43, Quibdo-choco', 'Completo', '26.44'),
(26, NULL, '1313960907', NULL, '1313960907', '1313960907&approved&1313960907&approved&credit_card&8664518812&23627858-78f66d85-c93e-4313-8c7e-bce8b5b7cb42&MCO&aggregator&null', 3, '2023-04-11 15:56:20', '10.00', '47342.52', '197342.52', 3, 'carrera 7 \" 27 - 43, Quibdó-chocó', 'Completo', '41.71');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `permisos`
--

CREATE TABLE `permisos` (
  `idpermiso` bigint(20) NOT NULL,
  `rolid` bigint(20) NOT NULL,
  `moduloid` bigint(20) NOT NULL,
  `r` int(11) NOT NULL DEFAULT 0,
  `w` int(11) NOT NULL DEFAULT 0,
  `u` int(11) NOT NULL DEFAULT 0,
  `d` int(11) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_spanish_ci;

--
-- Volcado de datos para la tabla `permisos`
--

INSERT INTO `permisos` (`idpermiso`, `rolid`, `moduloid`, `r`, `w`, `u`, `d`) VALUES
(1, 1, 1, 1, 1, 1, 1),
(2, 1, 2, 1, 1, 1, 1),
(3, 1, 3, 1, 1, 1, 1),
(4, 1, 4, 1, 1, 1, 1),
(5, 1, 5, 1, 1, 1, 1),
(6, 1, 6, 1, 1, 1, 1),
(7, 1, 7, 1, 1, 1, 1),
(8, 1, 8, 1, 1, 1, 1),
(9, 1, 9, 1, 1, 1, 1),
(10, 1, 10, 1, 1, 1, 1),
(11, 2, 1, 1, 1, 1, 1),
(12, 2, 2, 0, 0, 0, 0),
(13, 2, 3, 1, 1, 1, 0),
(14, 2, 4, 0, 0, 0, 0),
(15, 2, 5, 1, 1, 1, 0),
(16, 2, 6, 0, 0, 0, 0),
(17, 2, 7, 1, 0, 0, 0),
(18, 2, 8, 1, 0, 0, 0),
(19, 2, 9, 1, 1, 1, 1),
(20, 3, 1, 1, 0, 0, 0),
(21, 3, 2, 0, 0, 0, 0),
(22, 3, 3, 0, 0, 0, 0),
(23, 3, 4, 0, 0, 0, 0),
(24, 3, 5, 1, 1, 0, 0),
(25, 3, 6, 0, 0, 0, 0),
(26, 3, 7, 0, 0, 0, 0),
(27, 3, 8, 0, 0, 0, 0),
(28, 3, 9, 0, 0, 0, 0),
(29, 4, 1, 1, 0, 0, 0),
(30, 4, 2, 0, 0, 0, 0),
(31, 4, 3, 1, 1, 1, 0),
(32, 4, 4, 1, 0, 0, 0),
(33, 4, 5, 1, 0, 1, 0),
(34, 4, 6, 0, 0, 0, 0),
(35, 4, 7, 1, 0, 0, 0),
(36, 4, 8, 1, 0, 0, 0),
(37, 4, 9, 0, 0, 0, 0),
(38, 2, 10, 0, 0, 0, 0),
(39, 3, 10, 0, 0, 0, 0),
(40, 4, 10, 0, 0, 0, 0);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `persona`
--

CREATE TABLE `persona` (
  `idpersona` bigint(20) NOT NULL,
  `identificacion` varchar(30) DEFAULT NULL,
  `nombres` varchar(80) NOT NULL,
  `apellidos` varchar(100) NOT NULL,
  `telefono` bigint(20) NOT NULL,
  `email_user` varchar(100) NOT NULL,
  `password` varchar(75) NOT NULL,
  `nit` varchar(20) DEFAULT NULL,
  `nombrefiscal` varchar(80) DEFAULT NULL,
  `direccionfiscal` varchar(100) DEFAULT NULL,
  `token` varchar(100) DEFAULT NULL,
  `rolid` bigint(20) NOT NULL,
  `datecreated` datetime NOT NULL DEFAULT current_timestamp(),
  `status` int(11) NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_spanish_ci;

--
-- Volcado de datos para la tabla `persona`
--

INSERT INTO `persona` (`idpersona`, `identificacion`, `nombres`, `apellidos`, `telefono`, `email_user`, `password`, `nit`, `nombrefiscal`, `direccionfiscal`, `token`, `rolid`, `datecreated`, `status`) VALUES
(1, '107745826', 'Administrador', 'del Sistema', 3155555555, 'prueba@gmail.com', '8d969eef6ecad3c29a3a629280e686cf0c3f5d5a86aff3ca12020c923adc6c92', NULL, NULL, NULL, 'e4142d7420fc55a77fac-46e159442a771efcc217-d3f131729569936a6639-1044b70bbd9bb3d16dcf', 1, '2022-10-23 10:36:08', 1),
(2, '542568956', 'Mateo', 'Mena Asprilla', 3124943527, 'hmenam@miuniclaretiana.edu.co', 'cbe7f5307c2a3e3bbb9ad8602d7db536c2fad6fa2b4d7c2f4ec58dd54a8e6e83', '', '', '', NULL, 3, '2022-12-27 16:20:06', 1),
(3, '85425695', 'Haminton', 'Mena Mena', 3124943527, 'hamintonjair@gmail.com', '8d969eef6ecad3c29a3a629280e686cf0c3f5d5a86aff3ca12020c923adc6c92', NULL, NULL, NULL, NULL, 3, '2022-12-29 10:22:30', 1),
(5, '24091989', 'Mateo', 'Mena asprilla', 3124943527, 'mafia00796@hotmail.com', '8d969eef6ecad3c29a3a629280e686cf0c3f5d5a86aff3ca12020c923adc6c92', NULL, NULL, NULL, NULL, 2, '2022-12-29 14:17:30', 1);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `post`
--

CREATE TABLE `post` (
  `idpost` bigint(20) NOT NULL,
  `titulo` varchar(255) NOT NULL,
  `contenido` text NOT NULL,
  `portada` varchar(100) DEFAULT NULL,
  `datecreate` datetime NOT NULL DEFAULT current_timestamp(),
  `ruta` varchar(255) NOT NULL,
  `status` int(11) NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_spanish_ci;

--
-- Volcado de datos para la tabla `post`
--

INSERT INTO `post` (`idpost`, `titulo`, `contenido`, `portada`, `datecreate`, `ruta`, `status`) VALUES
(1, 'Inicio', '<div class=\"p-t-80\"> <h3 class=\"ltext-103 cl5\">Nuestras marcas</h3> </div> <div> <p>Trabajamos con las mejores marcas del mundo ...</p> </div> <div class=\"row\"> <div class=\"col-md-3\"><img src=\"data:image/png;base64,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\" alt=\"\" width=\"110\" height=\"110\"></div> <div class=\"col-md-3\"><img src=\"https://static.vecteezy.com/system/resources/previews/010/994/431/original/puma-logo-black-symbol-with-name-clothes-design-icon-abstract-football-illustration-with-white-background-free-vector.jpg\" alt=\"\" width=\"110\" height=\"110\"></div> <div class=\"col-md-3\"><img src=\"https://www.brandemia.org/wp-content/uploads/2011/09/logo_nike_principal.jpg\" alt=\"\" width=\"110\" height=\"110\"></div> <div class=\"col-md-3\"><img src=\"https://thumbs.dreamstime.com/b/s%C3%ADmbolo-del-logo-adidas-dise%C3%B1o-de-ropa-icono-abstracto-%C3%ADcono-ropas-ilustraci%C3%B3n-vector-f%C3%BAtbol-253161227.jpg\" alt=\"\" width=\"110\" height=\"110\"></div> <div class=\"col-md-3\">&nbsp;</div> </div>', '', '2021-07-20 02:40:15', 'inicio', 1),
(2, 'Tienda', '<p>Contenido p&aacute;gina!</p>', '', '2021-08-06 01:21:27', 'tienda', 1),
(3, 'Carrito', '<p>Contenido p&aacute;gina!</p>', 'img_ec82adfc006ff1d356e5f4afa7ce04f4.jpg', '2021-08-06 01:21:52', 'carrito', 1),
(4, 'Nosotros', '<section class=\"bg0 p-t-75 p-b-120\"> <div class=\"container\"> <div class=\"row p-b-148\"> <div class=\"col-md-7 col-lg-8\"> <div class=\"p-t-7 p-r-85 p-r-15-lg p-r-0-md\"> <h3 class=\"mtext-111 cl2 p-b-16\"><span style=\"color: rgb(224, 62, 45);\">Historia</span></h3> <p class=\"stext-113 cl6 p-b-26\" style=\"text-align: justify;\">Lorem ipsum dolor sit amet, consectetur adipiscing elit. Mauris consequat consequat enim, non auctor massa ultrices non. Morbi sed odio massa. Quisque at vehicula tellus, sed tincidunt augue. Orci varius natoque penatibus et magnis dis parturient montes, nascetur ridiculus mus. Maecenas varius egestas diam, eu sodales metus scelerisque congue. Pellentesque habitant morbi tristique senectus et netus et malesuada fames ac turpis egestas. Maecenas gravida justo eu arcu egestas convallis. Nullam eu erat bibendum, tempus ipsum eget, dictum enim. Donec non neque ut enim dapibus tincidunt vitae nec augue. Suspendisse potenti. Proin ut est diam. Donec condimentum euismod tortor, eget facilisis diam faucibus et. Morbi a tempor elit.</p> <p class=\"stext-113 cl6 p-b-26\" style=\"text-align: justify;\">Donec gravida lorem elit, quis condimentum ex semper sit amet. Fusce eget ligula magna. Aliquam aliquam imperdiet sodales. Ut fringilla turpis in vehicula vehicula. Pellentesque congue ac orci ut gravida. Aliquam erat volutpat. Donec iaculis lectus a arcu facilisis, eu sodales lectus sagittis. Etiam pellentesque, magna vel dictum rutrum, neque justo eleifend elit, vel tincidunt erat arcu ut sem. Sed rutrum, turpis ut commodo efficitur, quam velit convallis ipsum, et maximus enim ligula ac ligula.</p> <p class=\"stext-113 cl6 p-b-26\">Any questions? Let us know in store at 8th floor, 379 Hudson St, New York, NY 10018 or call us on (+1) 96 716 6879</p> </div> </div> <div class=\"col-11 col-md-5 col-lg-4 m-lr-auto\"> <div class=\"how-bor1 \"> <div class=\"hov-img0\"><img src=\"https://cdn.pixabay.com/photo/2015/07/17/22/43/student-849825_1280.jpg\" alt=\"IMG\" width=\"500\" height=\"333\"></div> </div> </div> </div> <div class=\"row\"> <div class=\"order-md-2 col-md-7 col-lg-8 p-b-30\"> <div class=\"p-t-7 p-l-85 p-l-15-lg p-l-0-md\"> <h2 class=\"mtext-111 cl2 p-b-16\"><span style=\"color: rgb(224, 62, 45); background-color: rgb(255, 255, 255);\">Nuestra Misi&oacute;n</span></h2> <p class=\"stext-113 cl6 p-b-26\" style=\"text-align: justify;\">Mauris non lacinia magna. Sed nec lobortis dolor. Vestibulum rhoncus dignissim risus, sed consectetur erat. Pellentesque habitant morbi tristique senectus et netus et malesuada fames ac turpis egestas. Nullam maximus mauris sit amet odio convallis, in pharetra magna gravida. Praesent sed nunc fermentum mi molestie tempor. Morbi vitae viverra odio. Pellentesque ac velit egestas, luctus arcu non, laoreet mauris. Sed in ipsum tempor, consequat odio in, porttitor ante. Ut mauris ligula, volutpat in sodales in, porta non odio. Pellentesque tempor urna vitae mi vestibulum, nec venenatis nulla lobortis. Proin at gravida ante. Mauris auctor purus at lacus maximus euismod. Pellentesque vulputate massa ut nisl hendrerit, eget elementum libero iaculis.</p> <div class=\"bor16 p-l-29 p-b-9 m-t-22\"> <p class=\"stext-114 cl6 p-r-40 p-b-11\" style=\"text-align: justify;\">Creativity is just connecting things. When you ask creative people how they did something, they feel a little guilty because they didn\'t really do it, they just saw something. It seemed obvious to them after a while.</p> <span class=\"stext-111 cl8\"> - Steve Job&rsquo;s </span></div> </div> </div> <div class=\"order-md-1 col-11 col-md-5 col-lg-4 m-lr-auto p-b-30\"> <div class=\"how-bor2\"> <div class=\"hov-img0\"><img src=\"https://cdn.pixabay.com/photo/2015/07/17/22/43/student-849822_1280.jpg\" alt=\"IMG\" width=\"500\" height=\"333\"></div> </div> </div> </div> </div> </section>', 'img_14baeecd1a1ae2db97ffa205c41c601b.jpg', '2021-08-09 03:09:44', 'nosotros', 1),
(5, 'Contacto', '<p><iframe src=\"https://www.google.com/maps/embed?pb=!1m18!1m12!1m3!1d7940.244924528484!2d-76.65323309501001!3d5.695440827785409!2m3!1f0!2f0!3f0!3m2!1i1024!2i768!4f13.1!3m3!1m2!1s0x8e488f7096c3e221%3A0xf5b4bfc5f5fe5b68!2sParque%20San%20Judas%20Tadeo!5e0!3m2!1ses!2sco!4v1671402928411!5m2!1ses!2sco\" width=\"100%\" height=\"600\" allowfullscreen=\"allowfullscreen\" loading=\"lazy\"></iframe></p>', 'img_d7ae5f0ec7041afb6751b7ec8516be49.jpg', '2021-08-09 03:11:08', 'contacto', 1),
(6, 'Preguntas frecuentes', '<ol> <li><strong>&iquest;Cu&aacute;l es el tiempo de entrega de los producto? </strong>Lorem ipsum dolor sit amet consectetur adipisicing elit. Nobis sunt, corrupti hic aspernatur cumque alias, ipsam omnis iure ipsum, nostrum labore obcaecati natus repellendus consequatur est nemo sapiente dolorem dicta. Lorem, ipsum dolor sit amet consectetur adipisicing elit. Commodi, voluptas, consectetur iusto delectus quaerat ullam nesciunt! Quae doloribus deserunt qui fugit illo nobis ipsum, accusamus eius perferendis beatae culpa molestias!</li> <li><strong>&iquest;C&oacute;mo es la forma de env&iacute;o de los productos?</strong> Lorem ipsum dolor sit amet consectetur adipisicing elit. Nobis sunt, corrupti hic aspernatur cumque alias, ipsam omnis iure ipsum, nostrum labore obcaecati natus repellendus consequatur est nemo sapiente dolorem dicta. Lorem, ipsum dolor sit amet consectetur adipisicing elit. Commodi, voluptas, consectetur.</li> <li><strong>&iquest;Cu&aacute;l es el tiempo m&aacute;ximo para solicitar un reembolso?</strong> Lorem ipsum dolor sit amet consectetur adipisicing elit. Nobis sunt, corrupti hic aspernatur cumque alias, ipsam omnis iure ipsum, nostrum labore obcaecati natus repellendus consequatur est nemo sapiente dolorem dicta. Lorem, ipsum dolor sit amet consectetur adipisicing elit. Commodi, voluptas, consectetur iusto delectus quaerat ullam nesciunt!</li> </ol> <div> <div style=\"text-align: left;\">Otras preguntas</div> <div> <ul> <li><strong>&iquest;Qu&eacute; forma de pago aceptan? </strong></li> </ul> Lorem ipsum dolor sit amet consectetur adipisicing elit. Nobis sunt, corrupti hic aspernatur cumque alias, ipsam omnis iure ipsum, nostrum labore obcaecati natus repellendus consequatur est nemo sapiente dolorem dicta. Lorem, ipsum dolor sit amet consectetur adipisicing elit. Commodi, voluptas, consectetur iusto delectus quaerat ullam nesciunt!</div> <div>&nbsp;</div> <div> <ul> <li><strong>&iquest;Qu&eacute; forma de pago aceptan? </strong></li> </ul> Lorem ipsum dolor sit amet consectetur adipisicing elit. Nobis sunt, corrupti hic aspernatur cumque alias, ipsam omnis iure ipsum, nostrum labore obcaecati natus repellendus consequatur est nemo sapiente dolorem dicta. Lorem, ipsum dolor sit amet consectetur adipisicing elit. Commodi, voluptas, consectetur iusto delectus quaerat ullam nesciunt!</div> <div>&nbsp;</div> <div> <ul> <li><strong>&iquest;Qu&eacute; forma de pago aceptan? </strong></li> </ul> Lorem ipsum dolor sit amet consectetur adipisicing elit. Nobis sunt, corrupti hic aspernatur cumque alias, ipsam omnis iure ipsum, nostrum labore obcaecati natus repellendus consequatur est nemo sapiente dolorem dicta. Lorem, ipsum dolor sit amet consectetur adipisicing elit. Commodi, voluptas, consectetur iusto delectus quaerat ullam nesciunt!</div> <div>&nbsp;</div> <div>&nbsp;</div> <div>&nbsp;</div> </div>', 'img_b64d0a27fce55e3fa2ad8f47dcba5762.jpg', '2021-08-11 01:24:19', 'preguntas-frecuentes', 1),
(7, 'Términos y Condiciones', '<p>A continuaci&oacute;n se describen los t&eacute;rmino y condiciones de la Tienda Virtual!</p> <ol> <li>Pol&iacute;tica uno</li> </ol> <p>Lorem ipsum dolor sit amet consectetur adipisicing elit. Nobis sunt, corrupti hic aspernatur cumque alias, ipsam omnis iure ipsum, nostrum labore obcaecati natus repellendus consequatur est nemo sapiente dolorem dicta. Lorem, ipsum dolor sit amet consectetur adipisicing elit. Commodi, voluptas, consectetur iusto delectus quaerat ullam nesciunt! Quae doloribus deserunt qui fugit illo nobis ipsum, accusamus eius perferendis beatae culpa molestias!</p> <ol> <li>Termino dos</li> </ol> <p>Lorem ipsum dolor sit amet consectetur adipisicing elit. Nobis sunt, corrupti hic aspernatur cumque alias, ipsam omnis iure ipsum, nostrum labore obcaecati natus repellendus consequatur est nemo sapiente dolorem dicta. Lorem, ipsum dolor sit amet consectetur adipisicing elit. Commodi, voluptas, consectetur iusto delectus quaerat ullam nesciunt! Quae doloribus deserunt qui fugit illo nobis ipsum, accusamus eius perferendis beatae culpa molestias!</p> <ol> <li>Condici&oacute;n tres</li> </ol> <p>Lorem ipsum dolor sit amet consectetur adipisicing elit. Nobis sunt, corrupti hic aspernatur cumque alias, ipsam omnis iure ipsum, nostrum labore obcaecati natus repellendus consequatur est nemo sapiente dolorem dicta. Lorem, ipsum dolor sit amet consectetur adipisicing elit. Commodi, voluptas, consectetur iusto delectus quaerat ullam nesciunt! Quae doloribus deserunt qui fugit illo nobis ipsum, accusamus eius perferendis beatae culpa molestias!</p>', '', '2021-08-11 01:51:06', 'terminos-y-condiciones', 1),
(8, 'Sucursales', '<section class=\"py-5 text-center\"> <div class=\"container\"> <p><span style=\"background-color: rgb(255, 255, 255);\">Visitanos y obten los mejores precios del mercado, cualquier art&iacute;culo que necestas para vivir mejor</span></p> <a class=\"btn btn-info\" href=\"../../Tienda-online/tienda\">VER PRODUCTOS</a></div> </section> <div class=\"py-5 bg-light\"> <div class=\"container\"> <div class=\"row\"> <div class=\"col-md-4\"> <div class=\"card mb-4 box-shadow hov-img0\"><img src=\"https://abelosh.com/tienda_virtual/Assets/images/s1.jpg\" alt=\"Tienda Uno\" width=\"100%\" height=\"100%\"> <div class=\"card-body\"> <p class=\"card-text\">Lorem ipsum dolor, sit amet consectetur adipisicing elit. Quaerat necessitatibus eligendi, soluta ipsa natus, at earum qui enim, illum doloremque, accusantium autem nemo est esse nulla neque eaque repellendus amet.</p> <p>Direcci&oacute;n: Antigua Gautemala <br>Tel&eacute;fono: 4654645 <br>Correo: info@abelosh.com</p> </div> </div> </div> <div class=\"col-md-4\"> <div class=\"card mb-4 box-shadow hov-img0\"><img src=\"https://abelosh.com/tienda_virtual/Assets/images/s2.jpg\" alt=\"Sucural dos\" width=\"100%\" height=\"100%\"> <div class=\"card-body\"> <p class=\"card-text\">Lorem ipsum dolor, sit amet consectetur adipisicing elit. Quaerat necessitatibus eligendi, soluta ipsa natus, at earum qui enim, illum doloremque, accusantium autem nemo est esse nulla neque eaque repellendus amet.</p> <p>Direcci&oacute;n: Antigua Gautemala <br>Tel&eacute;fono: 4654645 <br>Correo: info@abelosh.com</p> </div> </div> </div> <div class=\"col-md-4\"> <div class=\"card mb-4 box-shadow hov-img0\"><img src=\"https://abelosh.com/tienda_virtual/Assets/images/s3.jpg\" alt=\"Sucural tres\" width=\"100%\" height=\"100%\"> <div class=\"card-body\"> <p class=\"card-text\">Lorem ipsum dolor, sit amet consectetur adipisicing elit. Quaerat necessitatibus eligendi, soluta ipsa natus, at earum qui enim, illum doloremque, accusantium autem nemo est esse nulla neque eaque repellendus amet.</p> <p>Direcci&oacute;n: Antigua Gautemala <br>Tel&eacute;fono: 4654645 <br>Correo: info@abelosh.com</p> </div> </div> </div> </div> </div> </div>', 'img_24093a706dda067bd8667d4a1bffa970.jpg', '2021-08-11 02:26:45', 'sucursales', 1),
(9, 'Not Found', '<h1>Error 404: P&aacute;gina no encontrada</h1> <p>No se encuentra la p&aacute;gina que ha solicitado.</p> <p>&nbsp;</p>', '', '2021-08-12 02:30:49', 'not-found', 1);
INSERT INTO `post` (`idpost`, `titulo`, `contenido`, `portada`, `datecreate`, `ruta`, `status`) VALUES
(11, 'Contactos', '<p>Contrariamente a la creencia popular, Lorem Ipsum no es simplemente texto aleatorio. Tiene sus ra&iacute;ces en una pieza de literatura latina cl&aacute;sica del a&ntilde;o 45 aC, por lo que tiene m&aacute;s de 2000 a&ntilde;os de antig&uuml;edad. Richard McClintock, profesor de lat&iacute;n en el Hampden-Sydney College en Virginia, busc&oacute; una de las palabras latinas m&aacute;s oscuras, consectetur, de un pasaje de Lorem Ipsum, y revisando las citas de la palabra en la literatura cl&aacute;sica, descubri&oacute; la fuente indudable. Lorem Ipsum proviene de las secciones 1.10.32 y 1.10.33 de \"de Finibus Bonorum et Malorum\" (Los extremos del bien y del mal) de Cicer&oacute;n, escrito en 45 a. Este libro es un tratado sobre la teor&iacute;a de la &eacute;tica, muy popular durante el Renacimiento. La primera l&iacute;nea de Lorem Ipsum, \"Lorem ipsum dolor sit amet..\", proviene de una l&iacute;nea en la secci&oacute;n 1.10.32.</p> <p>El trozo est&aacute;ndar de Lorem Ipsum utilizado desde la d&eacute;cada de 1500 se reproduce a continuaci&oacute;n para los interesados. Las secciones 1.10.32 y 1.10.33 de \"de Finibus Bonorum et Malorum\" de Cicer&oacute;n tambi&eacute;n se reproducen en su forma original exacta, acompa&ntilde;adas de versiones en ingl&eacute;s de la traducci&oacute;n de 1914</p> <p>&nbsp;</p> <p><img src=\"data:image/jpeg;base64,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\" width=\"533\" height=\"300\"></p>', '', '2022-12-21 14:06:20', 'contactos', 0);
INSERT INTO `post` (`idpost`, `titulo`, `contenido`, `portada`, `datecreate`, `ruta`, `status`) VALUES
(12, 'Menu', '<pre class=\"sweezy-custom-cursor-default-hover language-markup\"><code> </code></pre> <div class=\"menu-desktop\"> <ul class=\"main-menu\"> <li class=\"active-menu\"><a href=\"&lt;?php echo base_url(); ?&gt;\">Inicio</a></li> <li><a href=\"&lt;?php echo base_url(); ?&gt;tienda\">Tienda</a></li> <li><a href=\"&lt;?php echo base_url(); ?&gt;carrito\">Carrito</a></li> <li><a href=\"&lt;?php echo base_url(); ?&gt;nosotros\">Nosotros</a></li> <li><a href=\"&lt;?= base_url(); ?&gt;sucursales\">Sucursales</a></li> <li><a href=\"&lt;?php echo base_url(); ?&gt;contacto\">Contacto</a></li> <li><a href=\"&lt;?php%20echo%20base_url();%20?&gt;paginas\">P&aacute;ginas</a></li> </ul> </div> <pre class=\"sweezy-custom-cursor-default-hover language-markup\"><code> </code></pre>', '', '2022-12-21 14:46:30', 'menu', 0),
(13, 'Rutas', '<pre class=\"language-php sweezy-custom-cursor-default-hover\"><code>$route\'error\' = \'error_Page/Error_page\';</code></pre>', '', '2022-12-21 14:50:21', 'rutas', 0);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `producto`
--

CREATE TABLE `producto` (
  `idproducto` bigint(20) NOT NULL,
  `categoriaid` bigint(20) NOT NULL,
  `codigo` varchar(30) NOT NULL,
  `nombre` varchar(255) NOT NULL,
  `descripcion` text NOT NULL,
  `precio` decimal(11,2) NOT NULL,
  `stock` int(11) NOT NULL,
  `imagen` varchar(100) DEFAULT NULL,
  `datecreated` datetime NOT NULL DEFAULT current_timestamp(),
  `ruta` varchar(255) NOT NULL,
  `status` int(11) NOT NULL DEFAULT 1,
  `USD` decimal(11,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_spanish_ci;

--
-- Volcado de datos para la tabla `producto`
--

INSERT INTO `producto` (`idproducto`, `categoriaid`, `codigo`, `nombre`, `descripcion`, `precio`, `stock`, `imagen`, `datecreated`, `ruta`, `status`, `USD`) VALUES
(1, 1, '1452548', 'Chaquetas para hombres', '<table style=\"border-collapse: collapse; width: 99.8041%; height: 44.7916px;\" border=\"1\"><colgroup><col style=\"width: 50.0088%;\"><col style=\"width: 50.0088%;\"></colgroup> <tbody> <tr style=\"height: 22.3958px;\"> <td style=\"height: 22.3958px;\">Color</td> <td style=\"height: 22.3958px;\">Talla</td> </tr> <tr style=\"height: 22.3958px;\"> <td style=\"height: 22.3958px;\">Azul</td> <td style=\"height: 22.3958px;\">S, M, L</td> </tr> <tr> <td>Blanco</td> <td>L,&nbsp;</td> </tr> </tbody> </table>', '150000.00', 11, NULL, '2022-12-23 19:41:14', 'Chaquetas-para-hombres', 1, '31.71'),
(2, 3, '458526', 'Blusas', '<p style=\"text-align: center;\">Blusas talla &uacute;nica para mujeres</p>', '45000.00', 17, NULL, '2022-12-23 19:52:54', 'Blusas', 1, '9.52'),
(3, 1, '4856245', 'camisas', '<p>Camisas para caballeros</p>', '78000.00', 0, NULL, '2022-12-23 19:55:21', 'camisas', 1, '16.44'),
(4, 5, '485675', 'Reloj', '<p>Las mejores marcas de relojes para caballeros</p>', '110000.00', 1, NULL, '2022-12-23 19:57:18', 'Reloj', 1, '23.18'),
(6, 1, '4586435', 'Suéter polo para hombres', '<p>Marca polo</p>', '45000.00', 15, NULL, '2023-04-13 11:48:23', 'Sueter-polo-para-hombres', 1, '9.51'),
(7, 1, '97385465', 'Tenis nike', '<p>Tenis deportivos</p>', '150000.00', 16, NULL, '2023-04-13 11:50:40', 'Tenis-nike', 1, '31.71'),
(8, 1, '9234345', 'Tenis jordan', '<p>Lo mejor que hay</p>', '250999.00', 20, NULL, '2023-04-13 11:52:38', 'Tenis-jordan', 1, '53.06'),
(9, 1, '365436', 'Tenis adidas', '<p>Exclusivos para festivos</p>', '240999.00', 17, NULL, '2023-04-13 11:54:08', 'Tenis-adidas', 1, '50.95'),
(10, 5, '6492642', 'Reloj Samsung', '<p>reloj analogo y digital</p>', '59000.00', 15, NULL, '2023-04-13 12:02:34', 'Reloj-Samsung', 1, '12.47'),
(11, 5, '89202472', 'Reloj Casio', '<p>Reloj para Hombres</p>', '89999.00', 17, NULL, '2023-04-13 12:04:23', 'Reloj-Casio', 1, '19.02'),
(12, 6, '6213842', 'Gorra Beisolera', '<p>Exclusiva para deportes</p>', '77999.00', 30, NULL, '2023-04-13 12:06:08', 'Gorra-Beisolera', 1, '16.49'),
(13, 6, '82303452', 'Gorra casual', '<p>Exclusivamente para d&iacute;as casuales</p>', '35999.00', 25, NULL, '2023-04-13 12:08:00', 'Gorra-casual', 1, '7.61');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `reembolso`
--

CREATE TABLE `reembolso` (
  `id` bigint(20) NOT NULL,
  `pedidoid` bigint(20) NOT NULL,
  `idtransaccion` varchar(255) NOT NULL,
  `datosreembolso` text NOT NULL,
  `observacion` text NOT NULL,
  `status` varchar(150) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_spanish_ci;

--
-- Volcado de datos para la tabla `reembolso`
--

INSERT INTO `reembolso` (`id`, `pedidoid`, `idtransaccion`, `datosreembolso`, `observacion`, `status`) VALUES
(5, 3, '6MB22392YN976692E', '{\"id\":\"6MB22392YN976692E\",\"status\":\"COMPLETED\",\"links\":[{\"href\":\"https:\\/\\/api.sandbox.paypal.com\\/v2\\/payments\\/refunds\\/6MB22392YN976692E\",\"rel\":\"self\",\"method\":\"GET\"},{\"href\":\"https:\\/\\/api.sandbox.paypal.com\\/v2\\/payments\\/captures\\/79J56109L13937127\",\"rel\":\"up\",\"method\":\"GET\"}]}', 'esto es una prueba', 'COMPLETED'),
(6, 5, '1CK97018M3823411T', '{\"id\":\"1CK97018M3823411T\",\"status\":\"COMPLETED\",\"links\":[{\"href\":\"https:\\/\\/api.sandbox.paypal.com\\/v2\\/payments\\/refunds\\/1CK97018M3823411T\",\"rel\":\"self\",\"method\":\"GET\"},{\"href\":\"https:\\/\\/api.sandbox.paypal.com\\/v2\\/payments\\/captures\\/19W31870WD662084X\",\"rel\":\"up\",\"method\":\"GET\"}]}', 'esto es una prueba', 'COMPLETED');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `rol`
--

CREATE TABLE `rol` (
  `idrol` bigint(20) NOT NULL,
  `nombrerol` varchar(50) NOT NULL,
  `descripcion` text NOT NULL,
  `status` int(11) NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_spanish_ci;

--
-- Volcado de datos para la tabla `rol`
--

INSERT INTO `rol` (`idrol`, `nombrerol`, `descripcion`, `status`) VALUES
(1, 'Administrador', 'Acceso a todo el sistema', 1),
(2, 'Supervisor', 'Supervisor de tiendas', 1),
(3, 'Cliente', 'Clientes en general', 1),
(4, 'Vendedor', 'Operador de tienda', 1);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `suscripciones`
--

CREATE TABLE `suscripciones` (
  `idsuscripcion` bigint(20) NOT NULL,
  `nombre` varchar(200) NOT NULL,
  `email` varchar(200) NOT NULL,
  `datecreated` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_spanish_ci;

--
-- Volcado de datos para la tabla `suscripciones`
--

INSERT INTO `suscripciones` (`idsuscripcion`, `nombre`, `email`, `datecreated`) VALUES
(1, 'Haminton Jair Asprilla', 'ing.haminton@outlook.com', '2022-12-29 14:59:57');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `tipopago`
--

CREATE TABLE `tipopago` (
  `idtipopago` bigint(20) NOT NULL,
  `tipopago` varchar(100) NOT NULL,
  `status` int(11) NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_spanish_ci;

--
-- Volcado de datos para la tabla `tipopago`
--

INSERT INTO `tipopago` (`idtipopago`, `tipopago`, `status`) VALUES
(1, 'PayPal', 1),
(2, 'Efectivo', 1),
(3, 'Mercadopago', 1);

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `categoria`
--
ALTER TABLE `categoria`
  ADD PRIMARY KEY (`idcategoria`);

--
-- Indices de la tabla `contacto`
--
ALTER TABLE `contacto`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `detalle_pedido`
--
ALTER TABLE `detalle_pedido`
  ADD PRIMARY KEY (`id`),
  ADD KEY `pedidoid` (`pedidoid`),
  ADD KEY `productoid` (`productoid`);

--
-- Indices de la tabla `detalle_temp`
--
ALTER TABLE `detalle_temp`
  ADD PRIMARY KEY (`id`),
  ADD KEY `productoid` (`productoid`),
  ADD KEY `personaid` (`personaid`);

--
-- Indices de la tabla `empresa`
--
ALTER TABLE `empresa`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `imagen`
--
ALTER TABLE `imagen`
  ADD PRIMARY KEY (`id`),
  ADD KEY `productoid` (`productoid`);

--
-- Indices de la tabla `modulo`
--
ALTER TABLE `modulo`
  ADD PRIMARY KEY (`idmodulo`);

--
-- Indices de la tabla `pedido`
--
ALTER TABLE `pedido`
  ADD PRIMARY KEY (`idpedido`),
  ADD KEY `personaid` (`personaid`),
  ADD KEY `tipopagoid` (`tipopagoid`);

--
-- Indices de la tabla `permisos`
--
ALTER TABLE `permisos`
  ADD PRIMARY KEY (`idpermiso`),
  ADD KEY `rolid` (`rolid`),
  ADD KEY `moduloid` (`moduloid`);

--
-- Indices de la tabla `persona`
--
ALTER TABLE `persona`
  ADD PRIMARY KEY (`idpersona`),
  ADD KEY `rolid` (`rolid`);

--
-- Indices de la tabla `post`
--
ALTER TABLE `post`
  ADD PRIMARY KEY (`idpost`);

--
-- Indices de la tabla `producto`
--
ALTER TABLE `producto`
  ADD PRIMARY KEY (`idproducto`),
  ADD KEY `categoriaid` (`categoriaid`);

--
-- Indices de la tabla `reembolso`
--
ALTER TABLE `reembolso`
  ADD PRIMARY KEY (`id`),
  ADD KEY `pedidoid` (`pedidoid`);

--
-- Indices de la tabla `rol`
--
ALTER TABLE `rol`
  ADD PRIMARY KEY (`idrol`);

--
-- Indices de la tabla `suscripciones`
--
ALTER TABLE `suscripciones`
  ADD PRIMARY KEY (`idsuscripcion`);

--
-- Indices de la tabla `tipopago`
--
ALTER TABLE `tipopago`
  ADD PRIMARY KEY (`idtipopago`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `categoria`
--
ALTER TABLE `categoria`
  MODIFY `idcategoria` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT de la tabla `contacto`
--
ALTER TABLE `contacto`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT de la tabla `detalle_pedido`
--
ALTER TABLE `detalle_pedido`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=37;

--
-- AUTO_INCREMENT de la tabla `detalle_temp`
--
ALTER TABLE `detalle_temp`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=370;

--
-- AUTO_INCREMENT de la tabla `empresa`
--
ALTER TABLE `empresa`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT de la tabla `imagen`
--
ALTER TABLE `imagen`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=44;

--
-- AUTO_INCREMENT de la tabla `modulo`
--
ALTER TABLE `modulo`
  MODIFY `idmodulo` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT de la tabla `pedido`
--
ALTER TABLE `pedido`
  MODIFY `idpedido` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=27;

--
-- AUTO_INCREMENT de la tabla `permisos`
--
ALTER TABLE `permisos`
  MODIFY `idpermiso` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=63;

--
-- AUTO_INCREMENT de la tabla `persona`
--
ALTER TABLE `persona`
  MODIFY `idpersona` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT de la tabla `post`
--
ALTER TABLE `post`
  MODIFY `idpost` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT de la tabla `producto`
--
ALTER TABLE `producto`
  MODIFY `idproducto` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT de la tabla `reembolso`
--
ALTER TABLE `reembolso`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT de la tabla `rol`
--
ALTER TABLE `rol`
  MODIFY `idrol` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT de la tabla `suscripciones`
--
ALTER TABLE `suscripciones`
  MODIFY `idsuscripcion` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT de la tabla `tipopago`
--
ALTER TABLE `tipopago`
  MODIFY `idtipopago` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `detalle_pedido`
--
ALTER TABLE `detalle_pedido`
  ADD CONSTRAINT `detalle_pedido_ibfk_1` FOREIGN KEY (`pedidoid`) REFERENCES `pedido` (`idpedido`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `detalle_pedido_ibfk_2` FOREIGN KEY (`productoid`) REFERENCES `producto` (`idproducto`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Filtros para la tabla `detalle_temp`
--
ALTER TABLE `detalle_temp`
  ADD CONSTRAINT `detalle_temp_ibfk_1` FOREIGN KEY (`productoid`) REFERENCES `producto` (`idproducto`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Filtros para la tabla `imagen`
--
ALTER TABLE `imagen`
  ADD CONSTRAINT `imagen_ibfk_1` FOREIGN KEY (`productoid`) REFERENCES `producto` (`idproducto`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Filtros para la tabla `permisos`
--
ALTER TABLE `permisos`
  ADD CONSTRAINT `permisos_ibfk_1` FOREIGN KEY (`rolid`) REFERENCES `rol` (`idrol`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `permisos_ibfk_2` FOREIGN KEY (`moduloid`) REFERENCES `modulo` (`idmodulo`) ON DELETE CASCADE ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
