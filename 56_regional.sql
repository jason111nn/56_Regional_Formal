-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- 主機： 127.0.0.1
-- 產生時間： 2026-04-01 10:59:08
-- 伺服器版本： 10.4.32-MariaDB
-- PHP 版本： 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- 資料庫： `56_regional`
--

-- --------------------------------------------------------

--
-- 資料表結構 `areas`
--

CREATE TABLE `areas` (
  `id` int(11) NOT NULL,
  `title` varchar(255) NOT NULL COMMENT '中文標題',
  `title_en` varchar(255) NOT NULL COMMENT '英文標題',
  `image` varchar(255) NOT NULL COMMENT '圖片路徑'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- 傾印資料表的資料 `areas`
--

INSERT INTO `areas` (`id`, `title`, `title_en`, `image`) VALUES
(1, '台北 101 跨年煙火', 'Taipei 101 Fireworks', './media/1775033528_761.jpg'),
(50, '台北 101 跨年煙火', 'Taipei 101 Fireworks', './media/tp101.jpg'),
(51, '台中歌劇院光影秀', 'Taichung Opera House', './media/opera.jpg'),
(52, '台南安平古堡巡禮', 'Anping Old Fort', './media/anping.jpg'),
(53, '台北 101 跨年煙火', 'Taipei 101 Fireworks', './media/tp101.jpg'),
(54, '台北 101 跨年煙火', 'Taipei 101 Fireworks', './media/tp101.jpg'),
(55, '台中歌劇院光影秀', 'Taichung Opera House', './media/opera.jpg'),
(56, '台南安平古堡巡禮', 'Anping Old Fort', './media/anping.jpg'),
(57, '台北 101 跨年煙火', 'Taipei 101 Fireworks', './media/tp101.jpg'),
(58, '台北 101 跨年煙火', 'Taipei 101 Fireworks', './media/tp101.jpg'),
(59, '台中歌劇院光影秀', 'Taichung Opera House', './media/opera.jpg'),
(60, '台南安平古堡巡禮', 'Anping Old Fort', './media/anping.jpg'),
(61, '台北 101 跨年煙火', 'Taipei 101 Fireworks', './media/tp101.jpg'),
(62, '你好', 'hellow', './media/1775033554_916.jpg');

-- --------------------------------------------------------

--
-- 資料表結構 `regions`
--

CREATE TABLE `regions` (
  `id` int(1) NOT NULL,
  `key` text NOT NULL,
  `name` text NOT NULL,
  `name_en` text NOT NULL,
  `color` text NOT NULL,
  `summary` text NOT NULL,
  `summary_en` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- 傾印資料表的資料 `regions`
--

INSERT INTO `regions` (`id`, `key`, `name`, `name_en`, `color`, `summary`, `summary_en`) VALUES
(1, 'north', '北部', 'Northern', '#22c55e', '城市活力與自然：台北 101、夜市、九份老街、野柳的獨特地質。', 'Urban energy and nature: Taipei 101, night markets, Jiufen Old Street, and Yehliu unique geology.'),
(2, 'central', '中部', 'Central', '#06b6d4', '雲霧山水：日月潭單車環湖、台中藝術、阿里山日出森林。', 'Misty mountains and lakes: Sun Moon Lake cycling, Taichung art scene, and Alishan sunrise forests.'),
(3, 'south', '南部', 'Southern', '#f97316', '歷史風味與海灘：台南寺廟、高雄港區藝術、墾丁熱帶海岸。', 'Historic flavors and beaches: Tainan temples, Kaohsiung harbor art, and Kenting tropical coast.'),
(4, 'east', '東部', 'Eastern', '#8b5cf6', '原始海岸與峽谷：太魯閣大理石斷崖、花蓮海洋景觀、台東熱氣球氛圍。', 'Pristine coasts and canyons: Taroko marble cliffs, Hualien ocean views, and Taitung balloon vibes.');

-- --------------------------------------------------------

--
-- 資料表結構 `submissions`
--

CREATE TABLE `submissions` (
  `id` int(11) NOT NULL,
  `name` text NOT NULL,
  `email` text NOT NULL,
  `message` text NOT NULL,
  `create_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- 傾印資料表的資料 `submissions`
--

INSERT INTO `submissions` (`id`, `name`, `email`, `message`, `create_at`) VALUES
(1, 'FDF', 'DFGH@FDG.DFS', 'SDFGHNM', '2026-04-01 07:58:56'),
(2, 'FDF', 'DFGH@FDG.DFS', 'SDFGHNM', '2026-04-01 07:59:07'),
(4, 'njk', 'erty@f.dafsds', 'ertyh2cdd', '2026-04-01 08:37:39');

--
-- 已傾印資料表的索引
--

--
-- 資料表索引 `areas`
--
ALTER TABLE `areas`
  ADD PRIMARY KEY (`id`);

--
-- 資料表索引 `regions`
--
ALTER TABLE `regions`
  ADD PRIMARY KEY (`id`);

--
-- 資料表索引 `submissions`
--
ALTER TABLE `submissions`
  ADD PRIMARY KEY (`id`);

--
-- 在傾印的資料表使用自動遞增(AUTO_INCREMENT)
--

--
-- 使用資料表自動遞增(AUTO_INCREMENT) `areas`
--
ALTER TABLE `areas`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=63;

--
-- 使用資料表自動遞增(AUTO_INCREMENT) `regions`
--
ALTER TABLE `regions`
  MODIFY `id` int(1) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- 使用資料表自動遞增(AUTO_INCREMENT) `submissions`
--
ALTER TABLE `submissions`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
