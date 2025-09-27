CREATE TABLE `w_atm` (
  `id` int(11) NOT NULL,
  `shop_id` int(11) NOT NULL,
  `atm_name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `atm_in` double NOT NULL,
  `atm_out` double NOT NULL,
  `atm_recycle` double NOT NULL,
  `atm_rec_5` double NOT NULL,
  `atm_rec_10` double NOT NULL,
  `atm_rec_20` double NOT NULL,
  `atm_rec_50` double NOT NULL,
  `atm_rec_100` double NOT NULL,
  `atm_rec_200` double NOT NULL,
  `api_key_id` int(11) NOT NULL,
  `atm_status` enum('active','inactive') COLLATE utf8mb4_unicode_ci NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
