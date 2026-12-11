-- 来源：源仓HUB | https://yuancanghub.com
-- Empty database structure only.
SET NAMES utf8mb4;

CREATE TABLE IF NOT EXISTS `admin_extension_histories` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `type` tinyint(1) NOT NULL DEFAULT '1',
  `version` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '0',
  `detail` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `admin_extension_histories_name_index` (`name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `admin_extensions` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `version` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `is_enabled` tinyint(1) NOT NULL DEFAULT '0',
  `options` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `admin_extensions_name_unique` (`name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `admin_menu` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `parent_id` bigint(20) NOT NULL DEFAULT '0',
  `order` int(11) NOT NULL DEFAULT '0',
  `title` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `icon` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `uri` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=1 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `admin_modify_password_logs` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `user_id` int(10) unsigned DEFAULT '0' COMMENT '用户User_id',
  `username` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '用户名',
  `user_password_hash` varchar(80) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `new_password` varchar(80) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `operation_time` int(10) unsigned DEFAULT '0' COMMENT '操作时间',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `admin_operation_log` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `user_id` bigint(20) NOT NULL,
  `path` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `method` varchar(10) COLLATE utf8mb4_unicode_ci NOT NULL,
  `ip` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `input` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `admin_operation_log_user_id_index` (`user_id`)
) ENGINE=InnoDB AUTO_INCREMENT=1 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `admin_permission_menu` (
  `permission_id` bigint(20) NOT NULL,
  `menu_id` bigint(20) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  UNIQUE KEY `admin_permission_menu_permission_id_menu_id_unique` (`permission_id`,`menu_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `admin_permissions` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `slug` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `http_method` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `http_path` text COLLATE utf8mb4_unicode_ci,
  `order` int(11) NOT NULL DEFAULT '0',
  `parent_id` bigint(20) NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `admin_permissions_slug_unique` (`slug`)
) ENGINE=InnoDB AUTO_INCREMENT=1 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `admin_role_menu` (
  `role_id` bigint(20) NOT NULL,
  `menu_id` bigint(20) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  UNIQUE KEY `admin_role_menu_role_id_menu_id_unique` (`role_id`,`menu_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `admin_role_permissions` (
  `role_id` bigint(20) NOT NULL,
  `permission_id` bigint(20) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  UNIQUE KEY `admin_role_permissions_role_id_permission_id_unique` (`role_id`,`permission_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `admin_role_users` (
  `role_id` bigint(20) NOT NULL,
  `user_id` bigint(20) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  UNIQUE KEY `admin_role_users_role_id_user_id_unique` (`role_id`,`user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `admin_roles` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `slug` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `admin_roles_slug_unique` (`slug`)
) ENGINE=InnoDB AUTO_INCREMENT=1 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `admin_setting` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `module` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'common' COMMENT '模块：common - 通用',
  `title` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `key` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `value` text COLLATE utf8mb4_unicode_ci,
  `type` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'text' COMMENT '显示类型：text,radio,checkbox,image',
  `tips` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=1 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `admin_settings` (
  `slug` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `value` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`slug`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `admin_users` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `username` varchar(120) COLLATE utf8mb4_unicode_ci NOT NULL,
  `password` varchar(80) COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `avatar` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT 'images/yuancang-hub-icon.png',
  `remember_token` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `admin_users_username_unique` (`username`)
) ENGINE=InnoDB AUTO_INCREMENT=1 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `advice_category_translations` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `locale` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `category_id` smallint(6) DEFAULT NULL,
  `name` varchar(80) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=1 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `advices` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `user_id` int(11) DEFAULT NULL,
  `phone` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `email` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `realname` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `contents` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `imgs` text COLLATE utf8mb4_unicode_ci,
  `is_process` tinyint(1) NOT NULL DEFAULT '0' COMMENT '是否处理（默认0未处理 1已处理）',
  `process_note` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '处理备注',
  `process_time` datetime DEFAULT NULL COMMENT '处理时间',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `category_id` smallint(6) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `advices_category` (
  `id` smallint(6) NOT NULL AUTO_INCREMENT,
  `name` varchar(60) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '反馈问题类型名称',
  `status` tinyint(1) DEFAULT '1' COMMENT '状态1:显示 0：隐藏',
  `order` int(11) NOT NULL DEFAULT '1',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=1 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `agent_admin_menu` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `parent_id` bigint(20) NOT NULL DEFAULT '0',
  `order` int(11) NOT NULL DEFAULT '0',
  `title` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `icon` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `uri` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `extension` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `show` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=1 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `agent_admin_operation_log` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `user_id` bigint(20) NOT NULL,
  `path` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `method` varchar(10) COLLATE utf8mb4_unicode_ci NOT NULL,
  `ip` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `input` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `admin_operation_log_user_id_index` (`user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `agent_admin_permission_menu` (
  `permission_id` bigint(20) NOT NULL,
  `menu_id` bigint(20) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  UNIQUE KEY `admin_permission_menu_permission_id_menu_id_unique` (`permission_id`,`menu_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `agent_admin_permissions` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `slug` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `http_method` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `http_path` text COLLATE utf8mb4_unicode_ci,
  `order` int(11) NOT NULL DEFAULT '0',
  `parent_id` bigint(20) NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `admin_permissions_slug_unique` (`slug`)
) ENGINE=InnoDB AUTO_INCREMENT=1 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `agent_admin_role_menu` (
  `role_id` bigint(20) NOT NULL,
  `menu_id` bigint(20) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  UNIQUE KEY `admin_role_menu_role_id_menu_id_unique` (`role_id`,`menu_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `agent_admin_role_permissions` (
  `role_id` bigint(20) NOT NULL,
  `permission_id` bigint(20) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  UNIQUE KEY `admin_role_permissions_role_id_permission_id_unique` (`role_id`,`permission_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `agent_admin_role_users` (
  `role_id` bigint(20) NOT NULL,
  `user_id` bigint(20) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  UNIQUE KEY `admin_role_users_role_id_user_id_unique` (`role_id`,`user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `agent_admin_roles` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `slug` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `admin_roles_slug_unique` (`slug`)
) ENGINE=InnoDB AUTO_INCREMENT=1 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `agent_admin_users` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `username` varchar(120) COLLATE utf8mb4_unicode_ci NOT NULL,
  `password` varchar(80) COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_id` int(11) NOT NULL,
  `avatar` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT 'images/yuancang-hub-icon.png',
  `pid` int(11) NOT NULL,
  `remember_token` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `invite_code` int(11) DEFAULT NULL COMMENT '邀请码 5级代理才能拥有',
  `deep` int(11) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `admin_users_username_unique` (`username`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `agent_grade` (
  `id` tinyint(1) NOT NULL,
  `key` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `value` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `agent_grade_key_uindex` (`key`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `agent_users` (
  `id` int(11) NOT NULL COMMENT '用户ID',
  `remark` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '代理备注',
  `name` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '代理名称',
  `username` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '代理账户,登录代理后台的用户名',
  `avatar` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT 'images/yuancang-hub-icon.png' COMMENT '代理头像',
  `password` varchar(80) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '代理商后台密码',
  `place_rebate_rate` decimal(6,2) DEFAULT NULL COMMENT '渠道商返佣比例',
  `rebate_rate` decimal(6,4) DEFAULT NULL COMMENT '返佣倍率(如果其他倍率为空则默认使用该参数)',
  `rebate_rate_exchange` decimal(6,4) DEFAULT NULL COMMENT '币币分佣比例',
  `rebate_rate_subscribe` decimal(6,4) DEFAULT NULL COMMENT '申购分佣比例',
  `rebate_rate_contract` decimal(6,4) DEFAULT NULL COMMENT '合约分佣比例',
  `rebate_rate_option` decimal(6,4) DEFAULT NULL COMMENT '期权分佣比例',
  `status` tinyint(1) NOT NULL DEFAULT '1' COMMENT '代理账号状态',
  `deleted_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `rebate_rate_canset` decimal(6,2) DEFAULT NULL COMMENT '分佣比例（可设置下级的分佣比例）',
  `remember_token` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `app_version` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `client_type` tinyint(1) NOT NULL DEFAULT '1' COMMENT '1安卓2苹果',
  `version` char(20) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '版本号',
  `is_must` tinyint(1) NOT NULL DEFAULT '1' COMMENT '是否必须升级1是0否',
  `update_log` varchar(1000) COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '升级说明',
  `url` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '地址',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=1 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `article_category` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `pid` int(10) unsigned DEFAULT '0',
  `order` int(10) unsigned DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  `url` text COLLATE utf8mb4_unicode_ci,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=1 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `article_translations` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `article_id` int(10) unsigned DEFAULT NULL,
  `locale` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `title` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `body` longtext COLLATE utf8mb4_unicode_ci,
  `excerpt` text COLLATE utf8mb4_unicode_ci,
  PRIMARY KEY (`id`),
  UNIQUE KEY `locale_insurance` (`article_id`,`locale`)
) ENGINE=InnoDB AUTO_INCREMENT=1 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `articles` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `admin_user_id` int(10) unsigned DEFAULT '1' COMMENT '文章作者',
  `category_id` int(10) unsigned NOT NULL COMMENT '文章分类',
  `view_count` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '查看数',
  `cover` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '缩略图',
  `status` tinyint(1) NOT NULL DEFAULT '1' COMMENT '是否显示',
  `order` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '排序',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  `is_recommend` tinyint(1) DEFAULT '0' COMMENT '是否推荐 1:推荐 0:不推荐',
  PRIMARY KEY (`id`),
  KEY `articles_user_id_index` (`admin_user_id`),
  KEY `articles_category_id_index` (`category_id`)
) ENGINE=InnoDB AUTO_INCREMENT=1 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `banner` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT COMMENT '主键',
  `location_type` tinyint(1) NOT NULL DEFAULT '1' COMMENT '1:轮播图 2:LOGO',
  `tourl` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '跳转数据',
  `tourl_type` tinyint(1) DEFAULT '0' COMMENT '跳转类型 0不跳转 1跳APP页面',
  `status` tinyint(1) DEFAULT '1' COMMENT '是否显示 1显示0不显示',
  `order` int(10) unsigned DEFAULT '0' COMMENT '排序',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=1 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `banner_translations` (
  `id` smallint(6) NOT NULL AUTO_INCREMENT,
  `b_id` smallint(6) NOT NULL,
  `locale` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `imgurl` text COLLATE utf8mb4_unicode_ci,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=1 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `black_list` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `nation_name` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '黑名单国家名',
  `created_at` datetime NOT NULL COMMENT '创建时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `block_control_admin_menu` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `parent_id` bigint(20) NOT NULL DEFAULT '0',
  `order` int(11) NOT NULL DEFAULT '0',
  `title` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `icon` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `uri` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=1 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `block_control_admin_operation_log` (
  `id` bigint(20) unsigned NOT NULL,
  `user_id` bigint(20) NOT NULL,
  `path` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `method` varchar(10) COLLATE utf8mb4_unicode_ci NOT NULL,
  `ip` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `input` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `block_control_admin_operation_log_user_id_index` (`user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `block_control_admin_permission_menu` (
  `permission_id` bigint(20) NOT NULL,
  `menu_id` bigint(20) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  UNIQUE KEY `block_control_admin_permission_menu_permission_id_menu_id_unique` (`permission_id`,`menu_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `block_control_admin_permissions` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `slug` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `http_method` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `http_path` text COLLATE utf8mb4_unicode_ci,
  `order` int(11) NOT NULL DEFAULT '0',
  `parent_id` bigint(20) NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `block_control_admin_permissions_slug_unique` (`slug`)
) ENGINE=InnoDB AUTO_INCREMENT=1 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `block_control_admin_role_menu` (
  `role_id` bigint(20) NOT NULL,
  `menu_id` bigint(20) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  UNIQUE KEY `block_control_admin_role_menu_role_id_menu_id_unique` (`role_id`,`menu_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `block_control_admin_role_permissions` (
  `role_id` bigint(20) NOT NULL,
  `permission_id` bigint(20) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `block_control_admin_role_users` (
  `role_id` bigint(20) NOT NULL,
  `user_id` bigint(20) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `block_control_admin_roles` (
  `id` bigint(20) unsigned NOT NULL,
  `name` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `slug` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `block_control_admin_roles_slug_unique` (`slug`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `block_control_admin_users` (
  `id` bigint(20) unsigned NOT NULL,
  `username` varchar(120) COLLATE utf8mb4_unicode_ci NOT NULL,
  `password` varchar(80) COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `avatar` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT 'images/yuancang-hub-icon.png',
  `remember_token` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `bonus_logs` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `user_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '用户ID',
  `coin_id` int(10) unsigned DEFAULT '0' COMMENT '币种ID',
  `coin_name` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '币种名称',
  `account_type` tinyint(1) DEFAULT '1' COMMENT '账户类型',
  `rich_type` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '资产类型',
  `amount` decimal(12,4) unsigned DEFAULT '0.0000' COMMENT '数量',
  `log_type` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '日志类型',
  `status` tinyint(1) DEFAULT '1' COMMENT '状态 -1已关闭 1待发放 2已发放',
  `hand_time` datetime DEFAULT NULL COMMENT '发放时间',
  `bonusable_id` int(10) unsigned DEFAULT '0',
  `bonusable_type` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `category_translations` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `category_id` smallint(6) NOT NULL,
  `locale` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '语言类型',
  `name` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '分类名称',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=1 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `center_wallet` (
  `center_wallet_id` smallint(5) unsigned NOT NULL AUTO_INCREMENT,
  `center_wallet_name` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `center_wallet_account` varchar(80) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '中心钱包账户名',
  `center_wallet_address` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '中心钱包地址',
  `center_wallet_password` varchar(80) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `center_wallet_balance` decimal(25,12) unsigned NOT NULL DEFAULT '0.000000000000' COMMENT '中央钱包余额',
  `coin_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '币种id',
  `min_amount` decimal(12,4) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`center_wallet_id`)
) ENGINE=InnoDB AUTO_INCREMENT=1 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `coin_config` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT COMMENT 'id',
  `symbol` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '产品代码',
  `datetime` datetime DEFAULT NULL COMMENT '日期时间',
  `name` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '产品名称',
  `open` double(18,5) DEFAULT '0.00000' COMMENT '开盘价',
  `high` double(18,5) DEFAULT '0.00000' COMMENT '最高价',
  `low` double(18,5) DEFAULT '0.00000' COMMENT '最低价',
  `close` double(18,5) DEFAULT '0.00000' COMMENT '最新价',
  `min_amount` double(18,5) unsigned DEFAULT '0.00000' COMMENT '最小成交额',
  `max_amount` double(18,5) unsigned DEFAULT '0.00000' COMMENT '最大成交额',
  `status` tinyint(1) DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=1 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `coins` (
  `coin_id` int(10) unsigned NOT NULL AUTO_INCREMENT COMMENT '主键',
  `coin_name` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '虚拟货币名称',
  `symbol` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `qty_decimals` int(11) NOT NULL,
  `price_decimals` int(11) NOT NULL,
  `full_name` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `withdrawal_fee` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT '0',
  `withdrawal_min` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT '0',
  `withdrawal_max` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT '0',
  `coin_withdraw_message` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '提币时的注意事项',
  `coin_recharge_message` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '充值时的注意事项',
  `coin_transfer_message` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '划转时的注意事项',
  `coin_content` text COLLATE utf8mb4_unicode_ci,
  `coin_icon` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` tinyint(1) DEFAULT '1',
  `appKey` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `appSecret` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `official_website_link` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '官网链接',
  `white_paper_link` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '白皮书链接',
  `block_query_link` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '区块查询链接',
  `publish_time` datetime DEFAULT NULL COMMENT '发行时间',
  `total_issuance` bigint(20) DEFAULT NULL COMMENT '发行总量',
  `total_circulation` bigint(20) DEFAULT NULL COMMENT '流通总量',
  `crowdfunding_price` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `order` int(10) unsigned DEFAULT '1',
  `is_withdraw` tinyint(1) DEFAULT '0' COMMENT '区块提币',
  `is_recharge` tinyint(1) DEFAULT '0' COMMENT '区块充值',
  `can_recharge` tinyint(1) DEFAULT '0' COMMENT '可后台充值',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`coin_id`),
  UNIQUE KEY `coin_name` (`coin_name`)
) ENGINE=InnoDB AUTO_INCREMENT=1 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `collect` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `user_id` int(11) NOT NULL COMMENT '用户id',
  `pair_id` int(11) DEFAULT NULL,
  `pair_name` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '期权交易对名称',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=1 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `contact_info` (
  `id` tinyint(1) NOT NULL,
  `name` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '名称',
  `url` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '地址',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `contract_account` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `user_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '用户ID',
  `coin_id` int(10) unsigned DEFAULT NULL COMMENT '币种ID',
  `coin_name` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '币种名称',
  `margin_name` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'USDT' COMMENT '合约保证金币种',
  `usable_balance` decimal(20,8) unsigned NOT NULL DEFAULT '0.00000000' COMMENT '可用',
  `used_balance` decimal(20,8) unsigned NOT NULL DEFAULT '0.00000000' COMMENT '持仓保证金',
  `freeze_balance` decimal(20,8) unsigned NOT NULL DEFAULT '0.00000000' COMMENT '委托冻结',
  PRIMARY KEY (`id`),
  UNIQUE KEY `user_id` (`user_id`)
) ENGINE=InnoDB AUTO_INCREMENT=1 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `contract_deal_robot` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `contract_id` int(10) unsigned DEFAULT '0' COMMENT '合约ID',
  `symbol` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '符号',
  `bid_plus_unit` decimal(8,4) unsigned DEFAULT '0.0000' COMMENT '买单价格向上波动单位',
  `bid_plus_count` int(10) unsigned DEFAULT '0' COMMENT '买单价格向上波动计数',
  `bid_minus_unit` decimal(8,4) unsigned DEFAULT '0.0000' COMMENT '买单价格向下波动单位',
  `bid_minus_count` int(10) unsigned DEFAULT '0' COMMENT '买单价格向下波动计数',
  `ask_plus_unit` decimal(8,4) unsigned DEFAULT '0.0000' COMMENT '卖单价格向上波动单位',
  `ask_plus_count` int(10) unsigned DEFAULT '0' COMMENT '卖单价格向上波动计数',
  `ask_minus_unit` decimal(8,4) unsigned DEFAULT '0.0000' COMMENT '卖单价格向下波动单位',
  `ask_minus_count` int(10) unsigned DEFAULT '0' COMMENT '卖单价格向下波动计数',
  `status` tinyint(1) NOT NULL DEFAULT '0' COMMENT '0关闭 1开启',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `symbol` (`symbol`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `contract_entrust` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT COMMENT '主键',
  `order_no` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '0' COMMENT '订单号',
  `order_type` tinyint(1) NOT NULL DEFAULT '1' COMMENT '交易类型 1开仓 2平仓',
  `user_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '用户id',
  `side` tinyint(1) NOT NULL DEFAULT '1' COMMENT '买卖方向 1买入 2卖出',
  `contract_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '合约',
  `contract_coin_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '合约币种id',
  `symbol` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '合约symbol',
  `margin_coin_id` int(10) unsigned NOT NULL DEFAULT '1',
  `unit_amount` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `type` tinyint(1) NOT NULL DEFAULT '1' COMMENT '委托方式 1限价交易 2市价交易 3止盈止损',
  `entrust_price` decimal(20,8) unsigned DEFAULT NULL COMMENT '委托价格',
  `trigger_price` decimal(20,8) unsigned DEFAULT NULL,
  `amount` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '委托张数',
  `traded_amount` int(10) unsigned DEFAULT '0' COMMENT '已成交张数',
  `avg_price` decimal(20,8) unsigned DEFAULT NULL COMMENT '成交均价',
  `profit` decimal(20,8) DEFAULT NULL COMMENT '盈亏',
  `settle_profit` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '实际结算盈亏',
  `is_wear` tinyint(1) DEFAULT '0' COMMENT '是否穿仓',
  `lever_rate` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '杠杆倍数',
  `margin` decimal(20,8) DEFAULT NULL COMMENT '委托保证金',
  `fee` decimal(20,8) DEFAULT NULL COMMENT '委托手续费',
  `status` tinyint(1) NOT NULL DEFAULT '1' COMMENT '交易进度 0已撤单，1未成交，2部分成交，3全部成交',
  `hang_status` tinyint(1) DEFAULT '1',
  `cancel_time` int(10) unsigned DEFAULT NULL,
  `ts` int(10) unsigned NOT NULL DEFAULT '0',
  `system` tinyint(1) DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `user_id` (`user_id`),
  KEY `side` (`side`),
  KEY `contract_id` (`contract_id`)
) ENGINE=InnoDB AUTO_INCREMENT=1 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='合约委托';

CREATE TABLE IF NOT EXISTS `contract_order` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `contract_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '合约代码取值范围BTC-USD',
  `symbol` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL,
  `unit_amount` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `lever_rate` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '杠杆倍数',
  `order_type` tinyint(1) NOT NULL DEFAULT '1',
  `buy_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '买单ID',
  `sell_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '卖单ID',
  `buy_user_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '买家用户ID',
  `sell_user_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '卖家用户ID',
  `unit_price` decimal(20,8) unsigned NOT NULL DEFAULT '0.00000000' COMMENT '成交价格',
  `trade_amount` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '交易数量',
  `trade_buy_fee` decimal(20,8) unsigned DEFAULT '0.00000000' COMMENT '交易手续费',
  `trade_sell_fee` decimal(20,8) unsigned DEFAULT '0.00000000',
  `status` tinyint(1) NOT NULL DEFAULT '1' COMMENT '1代表已完成',
  `ts` int(10) unsigned NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `contract_order_buy_id_unique` (`buy_id`),
  UNIQUE KEY `contract_order_sell_id_unique` (`sell_id`)
) ENGINE=InnoDB AUTO_INCREMENT=1 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `contract_pair` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `symbol` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '合约symbol',
  `contract_coin_id` int(11) NOT NULL COMMENT '合约币种ID',
  `contract_coin_name` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '合约币种名称',
  `margin_coin_id` int(10) unsigned NOT NULL DEFAULT '1',
  `type` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT 'USDT保证金合约',
  `unit_amount` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '合约单张面值（USDT）',
  `maker_fee_rate` double(10,5) unsigned NOT NULL DEFAULT '0.00050' COMMENT 'Maker手续费率',
  `taker_fee_rate` double(10,5) unsigned NOT NULL DEFAULT '0.00050' COMMENT 'Taker手续费率',
  `status` tinyint(1) NOT NULL DEFAULT '1' COMMENT '状态',
  `trade_status` tinyint(1) NOT NULL DEFAULT '1' COMMENT '交易状态',
  `lever_rage` text COLLATE utf8mb4_unicode_ci COMMENT '杠杆倍数',
  `default_lever` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '默认杠杠',
  `min_qty` int(10) unsigned NOT NULL DEFAULT '1' COMMENT '单笔最小下单（张）',
  `max_qty` int(10) unsigned NOT NULL DEFAULT '1000' COMMENT '单笔最大下单（张）',
  `total_max_qty` int(10) unsigned NOT NULL DEFAULT '10000' COMMENT '最大持仓量（张）',
  `buy_spread` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `sell_spread` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `settle_spread` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `symbol` (`contract_coin_id`)
) ENGINE=InnoDB AUTO_INCREMENT=1 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `contract_position` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `user_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '用户ID',
  `side` tinyint(1) NOT NULL DEFAULT '1' COMMENT '方向 1多头仓位 2空头仓位',
  `contract_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '合约ID',
  `symbol` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `unit_amount` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `contract_coin_id` int(11) DEFAULT NULL,
  `margin_coin_id` int(11) DEFAULT NULL,
  `margin_mode` tinyint(1) DEFAULT '1' COMMENT '仓位模式：默认1全仓 2逐仓',
  `lever_rate` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '杠杆倍数',
  `liquidation_price` decimal(20,8) unsigned DEFAULT NULL COMMENT '预估强平价',
  `hold_position` int(10) DEFAULT '0' COMMENT '持仓数量',
  `avail_position` int(10) DEFAULT '0' COMMENT '可平数量',
  `freeze_position` int(10) DEFAULT '0' COMMENT '冻结数量',
  `position_margin` decimal(20,8) DEFAULT '0.00000000' COMMENT '保证金',
  `fee` decimal(12,5) DEFAULT '0.00000' COMMENT '手续费',
  `avg_price` decimal(20,8) unsigned DEFAULT '0.00000000' COMMENT '开仓平均价',
  `settlement_price` decimal(20,8) unsigned DEFAULT '0.00000000' COMMENT '结算基准价',
  `maintain_margin_rate` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '维持保证金率',
  `settled_pnl` decimal(20,8) DEFAULT NULL COMMENT '已结算收益',
  `realized_pnl` decimal(20,8) DEFAULT NULL COMMENT '已实现盈亏',
  `unrealized_pnl` decimal(20,8) DEFAULT '0.00000000' COMMENT '未实现盈亏',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `user_contract_side` (`user_id`,`side`,`contract_id`),
  KEY `symbol` (`symbol`)
) ENGINE=InnoDB AUTO_INCREMENT=1 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `contract_rebate` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `order_no` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '订单ID',
  `aid` int(11) NOT NULL DEFAULT '0' COMMENT '所属代理商UID',
  `user_id` int(11) NOT NULL COMMENT '用户UID(下单的用户ID)',
  `user_referrer` int(11) DEFAULT NULL COMMENT '代理商UID(佣金的代理ID)',
  `deep` int(11) DEFAULT NULL COMMENT '代理商层级(1为直推2为间推3为间推的间推以此类推)',
  `rebate_type` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '返佣类型(1直推返佣，2间推返佣)',
  `contract_pair` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '合约币对',
  `side` tinyint(1) NOT NULL COMMENT '成交方向(1买入2卖出)',
  `margin` decimal(20,8) NOT NULL COMMENT '委托保证金(USDT)',
  `fee` decimal(20,8) NOT NULL COMMENT '手续费数量',
  `rebate_rate` decimal(10,8) NOT NULL COMMENT '返佣率',
  `rebate` decimal(20,8) NOT NULL COMMENT '返还佣金',
  `status` tinyint(1) NOT NULL DEFAULT '0' COMMENT '结算状态(0未结算1已结算)',
  `order_time` timestamp NULL DEFAULT NULL COMMENT '下单时间',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=1 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `contract_share` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `bg_img` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '杠杆倍数',
  `text_img` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `peri_img` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `type` tinyint(4) DEFAULT '1' COMMENT '涨跌 1涨 2跌',
  `status` tinyint(1) DEFAULT '1',
  `created_at` int(11) DEFAULT NULL,
  `updated_at` int(11) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=1 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `contract_share_translations` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `contract_share_id` int(11) NOT NULL COMMENT '合约分享ID',
  `locale` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '语言',
  `title` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '标题',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=1 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `contract_strategy` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `user_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '用户ID',
  `contract_id` int(10) unsigned NOT NULL,
  `symbol` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL,
  `position_side` tinyint(1) NOT NULL COMMENT '仓位方向 1多仓 2空仓',
  `current_price` decimal(10,2) unsigned NOT NULL COMMENT '当前价',
  `sl_price` decimal(20,8) unsigned DEFAULT NULL COMMENT '止损委托价',
  `sl_trigger_price` decimal(20,8) unsigned DEFAULT NULL COMMENT '止损触发价',
  `sl_trigger_type` tinyint(1) DEFAULT NULL COMMENT '止损委托类型 1限价 2市价',
  `tp_price` decimal(20,8) unsigned DEFAULT NULL COMMENT '止盈委托价',
  `tp_trigger_price` decimal(20,8) unsigned DEFAULT NULL COMMENT '止盈触发价',
  `tp_trigger_type` tinyint(1) DEFAULT NULL COMMENT '止盈委托类型 1限价 2市价',
  `status` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `contract_id` (`contract_id`),
  KEY `symbol` (`symbol`),
  KEY `position_side` (`position_side`)
) ENGINE=InnoDB AUTO_INCREMENT=1 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `contract_wear_position_record` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `user_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '用户ID',
  `contract_id` int(10) unsigned NOT NULL COMMENT '合约ID',
  `symbol` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '合约symbol',
  `position_side` tinyint(1) NOT NULL COMMENT '仓位方向 1多仓 2空仓',
  `open_position_price` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '开仓价',
  `close_position_price` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '平仓价',
  `profit` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '盈亏',
  `settle_profit` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '实际结算盈亏',
  `loss` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `ts` int(10) unsigned DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=1 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `country` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `code` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `country_code` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `order` int(10) unsigned DEFAULT '255',
  `en_name` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=1 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `data_bt` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT COMMENT 'id',
  `pid` int(11) NOT NULL DEFAULT '0',
  `Symbol` varchar(28) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '产品代码',
  `Date` int(11) NOT NULL DEFAULT '0' COMMENT '时间戳',
  `datetime` datetime DEFAULT NULL,
  `Name` varchar(88) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '产品名称',
  `Open` double(18,5) NOT NULL DEFAULT '0.00000' COMMENT '开盘价',
  `High` double(18,5) NOT NULL DEFAULT '0.00000' COMMENT '最高价',
  `Low` double(18,5) NOT NULL DEFAULT '0.00000' COMMENT '最低价',
  `Close` double(18,5) NOT NULL DEFAULT '0.00000' COMMENT '最新价',
  `LastClose` double(18,5) DEFAULT '0.00000' COMMENT '昨收价（日线）',
  `Price2` double(18,5) DEFAULT '0.00000' COMMENT '期货当日结算价（盘中为0，收盘后交易所才提供）（日线）',
  `Price3` double(18,5) DEFAULT '0.00000' COMMENT '股票为成交总笔数，期货是前一交易日结算价（日线）',
  `Open_Int` double(18,5) DEFAULT '0.00000' COMMENT '仅期货有效，持仓（未平仓合约）',
  `Volume` double(18,5) DEFAULT '0.00000' COMMENT '成交量',
  `Amount` double(18,5) DEFAULT '0.00000' COMMENT '成交额',
  `is_1min` tinyint(1) DEFAULT '0',
  `is_5min` tinyint(1) DEFAULT '0' COMMENT '是否是5分钟线',
  `is_15min` tinyint(1) DEFAULT '0',
  `is_30min` tinyint(1) DEFAULT '0',
  `is_1h` tinyint(1) DEFAULT '0',
  `is_2h` tinyint(1) DEFAULT '0',
  `is_4h` tinyint(1) DEFAULT '0',
  `is_6h` tinyint(1) DEFAULT '0',
  `is_12h` tinyint(1) DEFAULT '0',
  `is_day` tinyint(1) DEFAULT '0',
  `is_week` tinyint(1) DEFAULT '0',
  `is_month` int(11) DEFAULT '0',
  PRIMARY KEY (`id`),
  KEY `Date` (`Date`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `data_stai` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT COMMENT 'id',
  `pid` int(11) NOT NULL DEFAULT '0',
  `Symbol` varchar(28) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '产品代码',
  `Date` int(11) NOT NULL DEFAULT '0' COMMENT '时间戳',
  `datetime` datetime DEFAULT NULL,
  `Name` varchar(88) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '产品名称',
  `Open` double(18,5) NOT NULL DEFAULT '0.00000' COMMENT '开盘价',
  `High` double(18,5) NOT NULL DEFAULT '0.00000' COMMENT '最高价',
  `Low` double(18,5) NOT NULL DEFAULT '0.00000' COMMENT '最低价',
  `Close` double(18,5) NOT NULL DEFAULT '0.00000' COMMENT '最新价',
  `LastClose` double(18,5) DEFAULT '0.00000' COMMENT '昨收价（日线）',
  `Price2` double(18,5) DEFAULT '0.00000' COMMENT '期货当日结算价（盘中为0，收盘后交易所才提供）（日线）',
  `Price3` double(18,5) DEFAULT '0.00000' COMMENT '股票为成交总笔数，期货是前一交易日结算价（日线）',
  `Open_Int` double(18,5) DEFAULT '0.00000' COMMENT '仅期货有效，持仓（未平仓合约）',
  `Volume` double(18,5) DEFAULT '0.00000' COMMENT '成交量',
  `Amount` double(18,5) DEFAULT '0.00000' COMMENT '成交额',
  `is_1min` tinyint(1) DEFAULT '0',
  `is_5min` tinyint(1) DEFAULT '0' COMMENT '是否是5分钟线',
  `is_15min` tinyint(1) DEFAULT '0',
  `is_30min` tinyint(1) DEFAULT '0',
  `is_1h` tinyint(1) DEFAULT '0',
  `is_2h` tinyint(1) DEFAULT '0',
  `is_4h` tinyint(1) DEFAULT '0',
  `is_6h` tinyint(1) DEFAULT '0',
  `is_12h` tinyint(1) DEFAULT '0',
  `is_day` tinyint(1) DEFAULT '0',
  `is_week` tinyint(1) DEFAULT '0',
  `is_month` int(11) DEFAULT '0',
  PRIMARY KEY (`id`),
  KEY `Date` (`Date`)
) ENGINE=InnoDB AUTO_INCREMENT=1 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `data_tkb` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT COMMENT 'id',
  `pid` int(11) NOT NULL,
  `Symbol` varchar(28) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '产品代码',
  `Date` int(11) NOT NULL DEFAULT '0' COMMENT '时间戳',
  `datetime` datetime DEFAULT NULL,
  `Name` varchar(88) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '产品名称',
  `Open` double(18,5) NOT NULL DEFAULT '0.00000' COMMENT '开盘价',
  `High` double(18,5) NOT NULL DEFAULT '0.00000' COMMENT '最高价',
  `Low` double(18,5) NOT NULL DEFAULT '0.00000' COMMENT '最低价',
  `Close` double(18,5) NOT NULL DEFAULT '0.00000' COMMENT '最新价',
  `LastClose` double(18,5) DEFAULT '0.00000' COMMENT '昨收价（日线）',
  `Price2` double(18,5) DEFAULT '0.00000' COMMENT '期货当日结算价（盘中为0，收盘后交易所才提供）（日线）',
  `Price3` double(18,5) DEFAULT '0.00000' COMMENT '股票为成交总笔数，期货是前一交易日结算价（日线）',
  `Open_Int` double(18,5) DEFAULT '0.00000' COMMENT '仅期货有效，持仓（未平仓合约）',
  `Volume` double(18,5) DEFAULT '0.00000' COMMENT '成交量',
  `Amount` double(18,5) DEFAULT '0.00000' COMMENT '成交额',
  `is_1min` tinyint(1) DEFAULT '0',
  `is_5min` tinyint(1) DEFAULT '0' COMMENT '是否是5分钟线',
  `is_15min` tinyint(1) DEFAULT '0',
  `is_30min` tinyint(1) DEFAULT '0',
  `is_1h` tinyint(1) DEFAULT '0',
  `is_2h` tinyint(1) DEFAULT '0',
  `is_4h` tinyint(1) DEFAULT '0',
  `is_6h` tinyint(1) DEFAULT '0',
  `is_12h` tinyint(1) DEFAULT '0',
  `is_day` tinyint(1) DEFAULT '0',
  `is_week` tinyint(1) DEFAULT '0',
  `is_month` int(11) DEFAULT '0',
  PRIMARY KEY (`id`),
  KEY `Date` (`Date`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `failed_jobs` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `connection` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `queue` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `exception` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `inside_trade_buy` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT COMMENT '主键',
  `order_no` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '0' COMMENT '订单号',
  `user_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '用户id',
  `entrust_type` tinyint(1) NOT NULL DEFAULT '1',
  `symbol` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '币对',
  `type` tinyint(1) NOT NULL COMMENT '委托方式 1限价交易 2市价交易 3止盈止损',
  `entrust_price` decimal(20,8) unsigned DEFAULT '0.00000000' COMMENT '委托价格',
  `trigger_price` decimal(20,8) unsigned DEFAULT NULL COMMENT '触发价',
  `quote_coin_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '基础币种',
  `base_coin_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '买入的币种',
  `amount` decimal(20,8) unsigned DEFAULT '0.00000000' COMMENT '委托数量',
  `traded_amount` decimal(20,8) unsigned NOT NULL DEFAULT '0.00000000' COMMENT '已成交数量',
  `money` decimal(20,8) unsigned DEFAULT '0.00000000' COMMENT '预期交易额',
  `traded_money` decimal(20,8) unsigned DEFAULT '0.00000000' COMMENT '已成交额',
  `status` tinyint(1) NOT NULL DEFAULT '1' COMMENT '交易进度 0已撤单，1未成交，2部分成交，3全部成交',
  `cancel_time` int(11) DEFAULT NULL COMMENT '撤单时间',
  `hang_status` tinyint(1) DEFAULT '1' COMMENT '挂单状态 0未挂单 1已挂单',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `trade_order` (`order_no`),
  KEY `user_id` (`user_id`),
  KEY `unit_price` (`entrust_price`),
  KEY `base_coin_id` (`quote_coin_id`),
  KEY `exchange_coin_id` (`base_coin_id`),
  KEY `status` (`status`)
) ENGINE=InnoDB AUTO_INCREMENT=1 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `inside_trade_deal_robot` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `pair_id` int(10) unsigned DEFAULT '0' COMMENT '交易对ID',
  `symbol` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '符号',
  `bid_plus_unit` decimal(8,4) unsigned DEFAULT '0.0000' COMMENT '买单价格向上波动单位',
  `bid_plus_count` int(10) unsigned DEFAULT '0' COMMENT '买单价格向上波动计数',
  `bid_minus_unit` decimal(8,4) unsigned DEFAULT '0.0000' COMMENT '买单价格向下波动单位',
  `bid_minus_count` int(10) unsigned DEFAULT '0' COMMENT '买单价格向下波动计数',
  `ask_plus_unit` decimal(8,4) unsigned DEFAULT '0.0000' COMMENT '卖单价格向上波动单位',
  `ask_plus_count` int(10) unsigned DEFAULT '0' COMMENT '卖单价格向上波动计数',
  `ask_minus_unit` decimal(8,4) unsigned DEFAULT '0.0000' COMMENT '卖单价格向下波动单位',
  `ask_minus_count` int(10) unsigned DEFAULT '0' COMMENT '卖单价格向下波动计数',
  `status` tinyint(1) NOT NULL DEFAULT '0' COMMENT '0关闭 1开启',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `symbol` (`symbol`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `inside_trade_order` (
  `order_id` int(10) unsigned NOT NULL AUTO_INCREMENT COMMENT '主键',
  `buy_order_no` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '买单订单号',
  `sell_order_no` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '卖单订单号',
  `buy_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '买单ID',
  `sell_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '卖单ID',
  `buy_user_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '买家用户ID',
  `sell_user_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '卖家用户ID',
  `unit_price` decimal(20,8) unsigned NOT NULL DEFAULT '0.00000000' COMMENT '成交价格',
  `symbol` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '币对',
  `quote_coin_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '报价币种',
  `base_coin_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '交换的币种',
  `trade_amount` decimal(20,8) unsigned NOT NULL DEFAULT '0.00000000' COMMENT '交易数量',
  `trade_money` decimal(20,8) unsigned NOT NULL DEFAULT '0.00000000' COMMENT '交易额',
  `trade_buy_fee` decimal(20,8) unsigned NOT NULL DEFAULT '0.00000000' COMMENT '交易买手续费',
  `trade_sell_fee` decimal(20,8) unsigned NOT NULL DEFAULT '0.00000000' COMMENT '交易卖手续费',
  `status` tinyint(1) NOT NULL DEFAULT '1' COMMENT '1代表已完成',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`order_id`),
  KEY `user_id` (`buy_user_id`)
) ENGINE=InnoDB AUTO_INCREMENT=1 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `inside_trade_pair` (
  `pair_id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `pair_name` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '交易对名称',
  `symbol` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `quote_coin_id` int(11) NOT NULL,
  `quote_coin_name` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL,
  `base_coin_id` int(11) NOT NULL,
  `base_coin_name` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL,
  `qty_decimals` int(10) unsigned NOT NULL DEFAULT '2',
  `price_decimals` int(10) unsigned NOT NULL DEFAULT '2',
  `min_qty` decimal(12,4) DEFAULT NULL,
  `min_total` decimal(12,4) DEFAULT NULL,
  `trigger_price_buy_rate` decimal(4,2) unsigned DEFAULT '1.10' COMMENT '3止盈止损委托 买入触发价设定限制比率',
  `trigger_price_sell_rate` decimal(4,2) unsigned DEFAULT '0.90' COMMENT '3止盈止损委托 卖出触发价设定限制比率',
  `sort` int(10) unsigned DEFAULT '255',
  `status` tinyint(1) NOT NULL DEFAULT '0' COMMENT '0下线 1上线',
  `trade_status` tinyint(1) DEFAULT '1',
  `is_market` tinyint(1) DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`pair_id`),
  UNIQUE KEY `symbol` (`symbol`)
) ENGINE=InnoDB AUTO_INCREMENT=1 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `inside_trade_risk` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `pair_id` int(10) unsigned DEFAULT '0' COMMENT '交易对ID',
  `pair_name` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '交易对名称',
  `symbol` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '符号',
  `up_or_down` tinyint(1) DEFAULT '1',
  `range` decimal(8,4) unsigned DEFAULT '0.0000',
  `status` tinyint(1) NOT NULL DEFAULT '0' COMMENT '0关闭 1开启',
  `start_time` int(10) unsigned DEFAULT '0' COMMENT '开始时间',
  `end_time` int(10) unsigned DEFAULT '0' COMMENT '结束时间 0表示一直运行',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `symbol` (`symbol`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `inside_trade_robot` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `pair_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '交易对ID',
  `symbol` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '符号',
  `order_amount` decimal(12,4) unsigned DEFAULT '0.0000' COMMENT '下单金额',
  `bid_place_threshold` decimal(8,4) DEFAULT '0.0000' COMMENT '买单价格比率',
  `ask_place_threshold` decimal(8,4) DEFAULT '0.0000' COMMENT '卖单价格比率',
  `status` tinyint(1) NOT NULL DEFAULT '0' COMMENT '0关闭 1开启',
  `start_time` int(10) unsigned DEFAULT '0' COMMENT '开始时间',
  `end_time` int(10) unsigned DEFAULT '0' COMMENT '结束时间 0表示一直运行',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `symbol` (`symbol`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `inside_trade_sell` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT COMMENT '主键',
  `order_no` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '0' COMMENT '订单号',
  `user_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '用户id',
  `entrust_type` tinyint(1) NOT NULL DEFAULT '2',
  `symbol` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '币对',
  `type` tinyint(1) NOT NULL COMMENT '委托方式 1限价交易 2市价交易 3止盈止损',
  `entrust_price` decimal(20,8) unsigned DEFAULT '0.00000000' COMMENT '委托价格',
  `trigger_price` decimal(20,8) unsigned DEFAULT NULL COMMENT '触发价',
  `quote_coin_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '基础币种',
  `base_coin_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '卖出的币种',
  `amount` decimal(20,8) unsigned NOT NULL DEFAULT '0.00000000' COMMENT '委托数量',
  `traded_amount` decimal(20,8) unsigned NOT NULL DEFAULT '0.00000000' COMMENT '已成交数量',
  `money` decimal(20,8) unsigned DEFAULT '0.00000000',
  `traded_money` decimal(20,8) unsigned DEFAULT '0.00000000' COMMENT '实际成交交易额',
  `status` tinyint(1) NOT NULL DEFAULT '1' COMMENT '交易进度 0已撤单，1未成交，2部分成交，3全部成交',
  `hang_status` tinyint(1) DEFAULT '1' COMMENT '挂单状态 0未挂单 1已挂单',
  `cancel_time` int(11) DEFAULT NULL COMMENT '撤单时间',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `trade_order` (`order_no`),
  KEY `user_id` (`user_id`),
  KEY `unit_price` (`entrust_price`),
  KEY `base_coin_id` (`quote_coin_id`),
  KEY `exchange_coin_id` (`base_coin_id`),
  KEY `status` (`status`)
) ENGINE=InnoDB AUTO_INCREMENT=1 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `invite_poster` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT COMMENT 'ID',
  `image` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` tinyint(1) NOT NULL COMMENT '状态',
  `is_default` tinyint(1) NOT NULL COMMENT '默认',
  `sort` tinyint(4) NOT NULL COMMENT '排序',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=1 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `jobs` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `queue` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `attempts` tinyint(1) NOT NULL,
  `reserved_at` int(10) unsigned DEFAULT NULL,
  `available_at` int(10) unsigned NOT NULL,
  `created_at` int(10) unsigned NOT NULL,
  PRIMARY KEY (`id`),
  KEY `jobs_queue_index` (`queue`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `kuangji` (
  `id` int(10) NOT NULL AUTO_INCREMENT,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT NULL,
  `min_amount` decimal(18,4) DEFAULT NULL COMMENT '最小数量',
  `max_amount` decimal(18,4) DEFAULT NULL COMMENT '最大数量	',
  `k_name_zh` varchar(100) DEFAULT NULL COMMENT '矿机名',
  `status` tinyint(1) unsigned NOT NULL DEFAULT '0' COMMENT '0:关闭1：开启',
  `sort` tinyint(1) NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=1 DEFAULT CHARSET=utf8;

CREATE TABLE IF NOT EXISTS `kuangji_account` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT COMMENT '主键',
  `user_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '用户id',
  `coin_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '币种id',
  `coin_name` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '币种名称',
  `usable_balance` decimal(20,8) unsigned NOT NULL DEFAULT '0.00000000' COMMENT '可用余额',
  `freeze_balance` decimal(20,8) unsigned NOT NULL DEFAULT '0.00000000' COMMENT '冻结余额',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `user_coin` (`user_id`,`coin_id`),
  KEY `user_id` (`user_id`),
  KEY `coin_id` (`coin_id`)
) ENGINE=InnoDB AUTO_INCREMENT=1 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `kuangji_coinlist` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `coin_id` int(11) NOT NULL COMMENT '币种ID',
  `coin_name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '币种名称',
  `status` tinyint(1) NOT NULL DEFAULT '0' COMMENT 'status 0禁用 1启用',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `coin_id` (`coin_id`),
  KEY `coin_name` (`coin_name`),
  KEY `status` (`status`)
) ENGINE=InnoDB AUTO_INCREMENT=1 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `kuangji_cycle` (
  `id` int(4) NOT NULL AUTO_INCREMENT,
  `kuang_id` int(10) DEFAULT NULL COMMENT '矿机id',
  `coin_id` int(11) NOT NULL COMMENT '币种名称',
  `coink_id` int(11) NOT NULL COMMENT '产出币种id',
  `cycle` int(3) unsigned NOT NULL COMMENT '周期',
  `amount` decimal(18,4) DEFAULT NULL COMMENT '质押数量',
  `annualized_rate` decimal(8,4) NOT NULL COMMENT '年化率',
  `status` tinyint(1) unsigned NOT NULL DEFAULT '0' COMMENT '0:关闭1：开启',
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `updated_at` timestamp NOT NULL DEFAULT '0000-00-00 00:00:00',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=1 DEFAULT CHARSET=utf8;

CREATE TABLE IF NOT EXISTS `kuangji_order` (
  `id` int(10) NOT NULL AUTO_INCREMENT,
  `user_id` int(10) unsigned NOT NULL,
  `coin_id` int(11) NOT NULL COMMENT '币种名称',
  `coink_id` int(11) NOT NULL COMMENT '产出币种id',
  `k_id` int(5) NOT NULL,
  `amount` decimal(20,4) NOT NULL COMMENT '购买数量',
  `status` tinyint(1) NOT NULL DEFAULT '1' COMMENT '1:未开始,2:释放中,3:释放完成',
  `Interest` decimal(15,6) NOT NULL DEFAULT '0.000000' COMMENT '已获得利息',
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '锁仓日',
  `updated_at` timestamp NOT NULL DEFAULT '0000-00-00 00:00:00' COMMENT '更新时间',
  `value_at` timestamp NOT NULL DEFAULT '0000-00-00 00:00:00' COMMENT '起息日',
  `end_at` timestamp NOT NULL DEFAULT '0000-00-00 00:00:00' COMMENT '计息结束日',
  `redemption_at` timestamp NOT NULL DEFAULT '0000-00-00 00:00:00' COMMENT '赎回到账时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=1 DEFAULT CHARSET=utf8;

CREATE TABLE IF NOT EXISTS `migrations` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `migration` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `batch` int(11) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=1 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `navigation` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `type` tinyint(1) NOT NULL DEFAULT '1' COMMENT '导航位置 1顶部 2服务 3 学院',
  `img` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '导航图片',
  `link_type` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '导航链接类型',
  `link_data` varchar(300) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '导航链接数据',
  `desc` text COLLATE utf8mb4_unicode_ci COMMENT '导航描述',
  `order` int(10) unsigned DEFAULT '1' COMMENT '排序',
  `status` tinyint(1) DEFAULT '1' COMMENT '是否显示在首页开关（0不显示1显示）',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=1 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `navigation_translations` (
  `id` smallint(6) NOT NULL AUTO_INCREMENT,
  `locale` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT 'NULL',
  `n_id` int(11) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=1 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `notifications` (
  `id` char(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `type` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `notifiable_type` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `notifiable_id` bigint(20) unsigned NOT NULL,
  `data` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `read_at` datetime DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `notifications_notifiable_type_notifiable_id_index` (`notifiable_type`,`notifiable_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `option_bet_coin` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `coin_id` int(10) unsigned NOT NULL COMMENT '主键',
  `coin_name` char(11) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '虚拟货币名称',
  `min_amount` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '最小购买量',
  `max_amount` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '最大购买量',
  `is_bet` tinyint(1) NOT NULL DEFAULT '1' COMMENT '是否可期权交易',
  `sort` int(10) unsigned NOT NULL DEFAULT '1' COMMENT '排序',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=1 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `option_pair` (
  `pair_id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `pair_name` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '交易对名称',
  `symbol` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `quote_coin_id` int(11) NOT NULL,
  `quote_coin_name` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL,
  `base_coin_id` int(11) NOT NULL,
  `base_coin_name` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL,
  `status` tinyint(1) NOT NULL DEFAULT '0',
  `trade_status` tinyint(1) DEFAULT '1',
  `sort` int(10) unsigned DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`pair_id`)
) ENGINE=InnoDB AUTO_INCREMENT=1 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `option_scene` (
  `scene_id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `scene_sn` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '编号',
  `time_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '期权场次id',
  `seconds` int(10) unsigned DEFAULT NULL,
  `pair_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '期权交易对id',
  `pair_time_name` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '期权场景名称',
  `up_odds` text COLLATE utf8mb4_unicode_ci,
  `down_odds` text COLLATE utf8mb4_unicode_ci,
  `draw_odds` text COLLATE utf8mb4_unicode_ci,
  `begin_time` int(10) unsigned NOT NULL COMMENT '开始时间',
  `end_time` int(10) unsigned NOT NULL COMMENT '结束时间',
  `begin_price` decimal(12,4) unsigned DEFAULT NULL COMMENT '开盘价',
  `end_price` decimal(12,4) unsigned DEFAULT NULL COMMENT '收盘价',
  `delivery_up_down` tinyint(1) DEFAULT NULL COMMENT '涨幅结果：1涨 2跌 3平',
  `delivery_range` decimal(17,8) DEFAULT NULL COMMENT '幅度绝对值',
  `delivery_time` int(10) unsigned DEFAULT NULL COMMENT '交割时间',
  `status` tinyint(1) NOT NULL DEFAULT '1' COMMENT '1--待购买 2--购买中 3--交割中 4--已交割',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`scene_id`),
  KEY `time_pair` (`time_id`,`pair_id`),
  KEY `time_id` (`time_id`),
  KEY `pair_id` (`pair_id`),
  KEY `begin_time` (`begin_time`),
  KEY `end_time` (`end_time`)
) ENGINE=InnoDB AUTO_INCREMENT=1 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `option_scene_order` (
  `order_id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `order_no` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `scene_id` bigint(20) unsigned NOT NULL COMMENT '场景ID',
  `pair_id` int(11) DEFAULT NULL,
  `time_id` int(11) DEFAULT NULL,
  `pair_name` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `time_name` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `user_id` int(10) unsigned NOT NULL COMMENT '用户ID',
  `bet_amount` decimal(12,4) unsigned NOT NULL DEFAULT '0.0000' COMMENT '购买数量',
  `bet_coin_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '币种ID',
  `bet_coin_name` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '币种名称',
  `odds_uuid` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '赔率ID',
  `odds` decimal(8,2) unsigned NOT NULL COMMENT '赔率（收益率）',
  `range` decimal(17,8) NOT NULL COMMENT '幅度绝对值（涨幅 跌幅）',
  `up_down` tinyint(1) NOT NULL COMMENT '1涨 2跌 3平',
  `status` tinyint(1) NOT NULL DEFAULT '1' COMMENT '状态 1待交割 2已交割',
  `fee` decimal(10,4) DEFAULT NULL COMMENT '手续费',
  `delivery_time` int(11) DEFAULT NULL COMMENT '交割时间',
  `delivery_amount` decimal(20,4) DEFAULT NULL,
  `begin_time` int(10) unsigned DEFAULT NULL,
  `end_time` int(10) unsigned DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `shoupan` decimal(11,2) DEFAULT NULL COMMENT '收盘价格',
  PRIMARY KEY (`order_id`)
) ENGINE=InnoDB AUTO_INCREMENT=1 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `option_time` (
  `time_id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `time_name` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '场次名称',
  `seconds` int(10) unsigned NOT NULL DEFAULT '0',
  `fee_rate` decimal(10,4) unsigned DEFAULT '0.0000',
  `odds_up_range` text COLLATE utf8mb4_unicode_ci,
  `odds_down_range` text COLLATE utf8mb4_unicode_ci,
  `odds_draw_range` text COLLATE utf8mb4_unicode_ci,
  `status` tinyint(1) NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`time_id`)
) ENGINE=InnoDB AUTO_INCREMENT=1 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `otc_account` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT COMMENT '主键',
  `user_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '用户id',
  `coin_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '币种id',
  `coin_name` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '币种名称',
  `usable_balance` decimal(20,8) unsigned NOT NULL DEFAULT '0.00000000' COMMENT '可用余额',
  `freeze_balance` decimal(20,8) unsigned NOT NULL DEFAULT '0.00000000' COMMENT '冻结余额',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `user_coin` (`user_id`,`coin_id`),
  KEY `user_id` (`user_id`),
  KEY `coin_id` (`coin_id`)
) ENGINE=InnoDB AUTO_INCREMENT=1 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `otc_appeal` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `order_id` bigint(20) NOT NULL COMMENT '订单ID',
  `user_id` bigint(20) NOT NULL COMMENT '用户ID',
  `describe` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '描述',
  `image` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '照片',
  `status` tinyint(1) NOT NULL DEFAULT '1' COMMENT '0 已删除 1已经提交 2已解决 3解决失败',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `otc_coinlist` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `coin_id` int(11) NOT NULL COMMENT '币种ID',
  `coin_name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '币种名称',
  `limit_amount` decimal(8,4) NOT NULL DEFAULT '0.1000' COMMENT '最低发布数量',
  `max_register_time` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '72' COMMENT '最大挂单时间(按小时计算)',
  `max_register_num` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '1' COMMENT '最大挂单数',
  `status` tinyint(1) NOT NULL DEFAULT '0' COMMENT 'status 0禁用 1启用',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `coin_id` (`coin_id`),
  KEY `coin_name` (`coin_name`),
  KEY `status` (`status`)
) ENGINE=InnoDB AUTO_INCREMENT=1 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `otc_entrust` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `user_id` int(11) NOT NULL COMMENT '用户ID',
  `side` int(11) NOT NULL DEFAULT '0' COMMENT '1买 2卖',
  `order_sn` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '广告单号',
  `coin_id` int(11) NOT NULL COMMENT '币种ID',
  `coin_name` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '币种名字',
  `min_num` decimal(20,6) DEFAULT NULL COMMENT '最小限额',
  `max_num` decimal(20,6) DEFAULT NULL COMMENT '最大限额',
  `note` text COLLATE utf8mb4_unicode_ci COMMENT '备注',
  `pay_type` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '付款方式',
  `publish_time` int(10) unsigned NOT NULL COMMENT '发布时间',
  `price` decimal(20,6) unsigned NOT NULL COMMENT '价格',
  `amount` decimal(20,6) unsigned NOT NULL DEFAULT '0.000000' COMMENT '数量',
  `cur_amount` decimal(20,6) unsigned NOT NULL DEFAULT '0.000000',
  `lock_amount` decimal(20,6) unsigned NOT NULL DEFAULT '0.000000' COMMENT '已成交数量',
  `order_count` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '下单次数',
  `deal_count` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '成交次数',
  `deal_rate` decimal(4,2) unsigned DEFAULT '0.00' COMMENT '成交率',
  `status` tinyint(1) NOT NULL DEFAULT '1' COMMENT '状态 1正常 0撤销 2已完成',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `overed_at` datetime DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `user_id` (`user_id`),
  KEY `side` (`side`),
  KEY `coin_id` (`coin_id`),
  KEY `coin_name` (`coin_name`),
  KEY `deal_count` (`deal_count`),
  KEY `status` (`status`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `otc_order` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `trans_type` tinyint(1) NOT NULL COMMENT '1买 2卖',
  `order_sn` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '订单单号',
  `user_id` int(10) unsigned NOT NULL COMMENT 'UID',
  `other_uid` int(10) unsigned NOT NULL COMMENT '对方UID',
  `entrust_id` int(10) unsigned NOT NULL COMMENT '委托ID',
  `coin_id` int(11) NOT NULL COMMENT '币种ID',
  `coin_name` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '币种名称',
  `amount` double(9,2) NOT NULL COMMENT '数量',
  `pay_type` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `price` double(9,2) DEFAULT NULL COMMENT '单价',
  `money` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `order_time` int(10) unsigned DEFAULT NULL COMMENT '下单时间',
  `pay_time` int(10) unsigned DEFAULT NULL COMMENT '支付时间',
  `deal_time` int(10) unsigned DEFAULT NULL COMMENT '成交时间',
  `status` tinyint(1) DEFAULT '1' COMMENT '0已取消 1待支付 2已支付待确认 3已完成 4申诉中',
  `appeal_status` tinyint(1) DEFAULT NULL COMMENT '申诉状态 1待处理 2处理中 3处理完成',
  `appeal_time` int(11) DEFAULT NULL,
  `paid_img` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '支付凭证图片',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `overed_at` datetime DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `trans_type` (`trans_type`),
  KEY `user_id` (`user_id`),
  KEY `coin_id` (`coin_id`),
  KEY `coin_name` (`coin_name`),
  KEY `status` (`status`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `performance` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `aid` int(10) unsigned DEFAULT '0' COMMENT '代理ID',
  `start_time` datetime DEFAULT NULL COMMENT '开始时间',
  `end_time` datetime DEFAULT NULL COMMENT '结束时间',
  `subscribe_performance` decimal(20,8) DEFAULT '0.00000000' COMMENT '申购业绩',
  `contract_performance` decimal(20,8) DEFAULT '0.00000000' COMMENT '合约业绩',
  `option_performance` decimal(20,8) DEFAULT '0.00000000' COMMENT '期权业绩',
  `subscribe_rebate_rate` double(10,4) DEFAULT '0.0000' COMMENT '申购返佣比率',
  `contract_rebate_rate` double(10,4) DEFAULT '0.0000' COMMENT '合约返佣比率',
  `option_rebate_rate` double(10,4) DEFAULT '0.0000' COMMENT '期权返佣比率',
  `subscribe_rebate` decimal(20,8) DEFAULT '0.00000000' COMMENT '申购返佣',
  `contract_rebate` decimal(20,8) DEFAULT '0.00000000' COMMENT '合约返佣',
  `option_rebate` decimal(20,8) DEFAULT '0.00000000' COMMENT '期权返佣',
  `status` tinyint(1) DEFAULT '1' COMMENT '状态',
  `remark` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `recharge_manual` (
  `id` int(11) NOT NULL AUTO_INCREMENT COMMENT 'ID',
  `uid` int(11) NOT NULL COMMENT '用户ID',
  `account` char(255) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '账号',
  `num` decimal(10,2) NOT NULL COMMENT '充值数量',
  `image` char(255) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '图片凭证',
  `status` int(11) NOT NULL COMMENT '状态;0=审核中,1=成功,2=驳回',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `second_config` (
  `id` int(10) NOT NULL AUTO_INCREMENT,
  `seconds` int(5) unsigned NOT NULL COMMENT '秒数',
  `profit_rate` decimal(10,5) NOT NULL COMMENT '收益率',
  `loss_rate` decimal(10,5) NOT NULL COMMENT '亏损率',
  `charge_rate` decimal(10,5) NOT NULL COMMENT '手续费率',
  `min_amount` int(9) NOT NULL COMMENT '最低起投',
  `status` tinyint(1) NOT NULL DEFAULT '1' COMMENT '1:正常,0:停用',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=1 DEFAULT CHARSET=utf8;

CREATE TABLE IF NOT EXISTS `second_order` (
  `id` int(10) NOT NULL AUTO_INCREMENT,
  `user_id` int(5) unsigned NOT NULL COMMENT '用户ID',
  `trade_pair_id` int(5) unsigned NOT NULL COMMENT '交易对',
  `amount` decimal(10,5) NOT NULL DEFAULT '0.00000' COMMENT '购买金额',
  `second_id` int(5) unsigned NOT NULL COMMENT '秒数',
  `expected` tinyint(1) NOT NULL DEFAULT '1' COMMENT '1:买涨,0:买跌',
  `order_price` decimal(10,5) NOT NULL DEFAULT '0.00000' COMMENT '下单点位',
  `close_price` decimal(10,5) NOT NULL DEFAULT '0.00000' COMMENT '平仓点位',
  `close_status` tinyint(1) NOT NULL DEFAULT '1' COMMENT '1:未平仓,0:已平仓',
  `result_status` tinyint(1) NOT NULL DEFAULT '0' COMMENT '0:默认,1:赢,2:输',
  `control_status` tinyint(1) unsigned NOT NULL DEFAULT '0' COMMENT '0:默认,1:赢,2:输',
  `charge` decimal(10,5) NOT NULL DEFAULT '0.00000' COMMENT '手续费',
  `profit` decimal(10,5) NOT NULL DEFAULT '0.00000' COMMENT '收益',
  `updated_at` datetime NOT NULL COMMENT '平仓时间',
  `created_at` datetime NOT NULL COMMENT '创建时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=1 DEFAULT CHARSET=utf8;

CREATE TABLE IF NOT EXISTS `second_user` (
  `id` int(10) NOT NULL AUTO_INCREMENT,
  `user_id` int(5) unsigned NOT NULL COMMENT '用户ID',
  `result_status` tinyint(1) NOT NULL DEFAULT '0' COMMENT '1:赢,0:输',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=1 DEFAULT CHARSET=utf8;

CREATE TABLE IF NOT EXISTS `subscribe_activity` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `start_time` datetime DEFAULT NULL COMMENT '开始时间',
  `end_time` datetime DEFAULT NULL COMMENT '结束时间',
  `params` text COLLATE utf8mb4_unicode_ci COMMENT '活动参数设置',
  `status` tinyint(1) DEFAULT '1' COMMENT '状态 0-结束 1-启用',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `translate` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `lang` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL,
  `json_content` text COLLATE utf8mb4_unicode_ci,
  `file` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=1 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `user_agreement_logs` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `user_id` int(10) unsigned NOT NULL DEFAULT '0',
  `type` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `open_time` int(10) unsigned DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `user_auth` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `user_id` int(11) NOT NULL COMMENT '用户ID',
  `country_id` int(11) DEFAULT NULL,
  `country_code` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '国家代码',
  `realname` varchar(55) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '真实姓名',
  `id_card` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '证件号码',
  `birthday` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '出生日期',
  `address` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '居住地址',
  `city` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '城市',
  `postal_code` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '邮政编码',
  `extra` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '额外信息',
  `phone` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '电话号码',
  `type` tinyint(1) NOT NULL DEFAULT '1' COMMENT '证件类型 默认1身份证',
  `front_img` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '正面照',
  `back_img` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '背面照',
  `hand_img` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '手持照',
  `check_time` datetime DEFAULT NULL COMMENT '审核时间',
  `primary_status` tinyint(1) DEFAULT '1' COMMENT '初级认证状态 1已认证',
  `status` tinyint(1) DEFAULT '0' COMMENT '高级认证状态 0未认证,1待审核,2已通过,3已驳回',
  `remark` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=1 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `user_grade` (
  `grade_id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `grade_name` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '级别名称',
  `grade_name_en` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `grade_name_tw` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `grade_img` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '图标',
  `ug_self_vol` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT '0' COMMENT '升级所需自身交易量',
  `ug_recommend_grade` int(10) unsigned DEFAULT '0' COMMENT '升级需推荐会员级别',
  `ug_recommend_num` int(10) unsigned DEFAULT '0' COMMENT '升级需推荐的会员数',
  `ug_total_vol` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT '0' COMMENT '升级所需所有直推总交易量',
  `ug_direct_vol` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT '0' COMMENT '升级所需单个直推用户交易量',
  `ug_direct_vol_num` int(10) unsigned DEFAULT '0' COMMENT '升级所需直推用户达到交易量用户数量',
  `ug_direct_recharge` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT '0' COMMENT '升级所需单个直推用户充值量',
  `ug_direct_recharge_num` int(10) unsigned DEFAULT '0' COMMENT '升级所需直推用户达到充值量用户数量',
  `bonus` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '分红权益',
  `status` tinyint(1) DEFAULT '1' COMMENT '状态',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`grade_id`)
) ENGINE=InnoDB AUTO_INCREMENT=1 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `user_legal_order` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `user_id` int(11) NOT NULL COMMENT '用户id',
  `order_on` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '订单编号',
  `amount` double(20,8) NOT NULL COMMENT '订单金额',
  `number` double(20,8) NOT NULL COMMENT '订单数量',
  `unitPrice` double(20,8) NOT NULL COMMENT '单价',
  `currency` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '币种',
  `type` varchar(18) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '类型：buy买 sell卖',
  `status` varchar(4) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '1' COMMENT '订单状态：1待付款 2待放币，3申诉中 4交易完成 5已取消',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `failure_time` varchar(11) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '失效时间',
  `pay_type` varchar(3) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '购买类型：0币数量，1人民币',
  `remarks` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '说明',
  `is_callback` varchar(3) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '0' COMMENT '回调：0没有，1已处理',
  `url` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '第三方地址',
  `order_status` tinyint(4) NOT NULL DEFAULT '1' COMMENT '是否审核：0未审核 1已审核 2驳回',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=1 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `user_login_logs` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `user_id` int(10) unsigned DEFAULT '0' COMMENT '用户User_id',
  `username` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '登录用户名字',
  `login_time` int(10) unsigned DEFAULT '0' COMMENT '登录时间',
  `login_ip` varchar(16) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '登录IP地址',
  `login_site` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '登陆地点',
  `login_type` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '登录类型',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=1 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `user_payments` (
  `id` int(11) NOT NULL AUTO_INCREMENT COMMENT '会员支付方式表',
  `user_id` int(11) NOT NULL COMMENT '会员id',
  `pay_type` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'bank_card' COMMENT 'bank_card银行卡，alipay支付宝，wechat微信',
  `bank_name` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '银行名称',
  `real_name` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '持卡人姓名',
  `card_no` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'bank_card->卡号 wechat->账户名称  alipay->账户名称',
  `open_bank` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '开户支行',
  `code_img` varchar(1000) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '微信/支付宝 二维码',
  `status` tinyint(1) NOT NULL DEFAULT '1' COMMENT '状态 0禁用 1开启',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `user_subscribe` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `coin_name` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '0' COMMENT '币种英文名',
  `issue_price` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '0' COMMENT '发行价',
  `subscribe_currency` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '0' COMMENT '申购币种',
  `expected_time_online` datetime DEFAULT NULL COMMENT '预计上线时间',
  `start_subscription_time` datetime DEFAULT NULL COMMENT '开始申购时间',
  `end_subscription_time` datetime DEFAULT NULL COMMENT '结束申购时间',
  `announce_time` datetime DEFAULT NULL COMMENT '公布结果时间',
  `status` int(11) DEFAULT '1' COMMENT '1 代表预热  2 开始申购 3结束申购 4 公布结果',
  `project_details` varchar(500) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '项目详情',
  `en_project_details` varchar(800) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '英文项目详情',
  `maximum_purchase` int(11) DEFAULT NULL COMMENT '最大申购',
  `minimum_purchase` int(11) DEFAULT NULL COMMENT '最少申购',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=1 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `user_subscribe_record` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `user_id` int(11) NOT NULL COMMENT '用户ID',
  `payment_amount` decimal(25,4) NOT NULL COMMENT '认购付款的币种数量',
  `payment_currency` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '支付的币种',
  `subscription_time` int(11) NOT NULL COMMENT '申购时间',
  `subscription_currency_name` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '申购的币种名称',
  `subscription_currency_amount` decimal(25,2) NOT NULL COMMENT '申购的币种数量',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=1 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `user_transfer_record` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `user_id` int(11) NOT NULL COMMENT '用户ID',
  `coin_id` int(11) DEFAULT NULL COMMENT '币种ID',
  `coin_name` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '币种名称',
  `draw_out_direction` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '划出地址',
  `into_direction` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '划转方向',
  `amount` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '划转数量',
  `status` int(11) NOT NULL COMMENT '1代表成功,2代表失败',
  `datetime` int(11) NOT NULL COMMENT '划转时间',
  `order_status` tinyint(4) NOT NULL DEFAULT '1' COMMENT '是否审核：0未审核 1已审核 2驳回',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=1 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `user_transfer_translation` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `en_direction_out` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '转出',
  `en_direction_in` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '转入',
  `tw_direction_out` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '台湾字体转出方向',
  `tw_direction_in` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '台湾字体转入方向',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `user_upgrade_logs` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `user_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '用户id',
  `user_old_grade` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '用户级别',
  `user_new_grade` decimal(10,2) NOT NULL DEFAULT '0.00' COMMENT '目标级别',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `user_wallet` (
  `wallet_id` int(10) unsigned NOT NULL AUTO_INCREMENT COMMENT '主键',
  `user_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '用户id',
  `coin_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '虚拟货币钱包类型id',
  `coin_name` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '币种名称',
  `omni_wallet_address` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '钱包地址',
  `trx_wallet_address` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `wallet_address` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '钱包地址',
  `raw_data` text COLLATE utf8mb4_unicode_ci COMMENT '地址原始数据（存储公钥私钥密码等数据）',
  `usable_balance` decimal(20,8) unsigned NOT NULL DEFAULT '0.00000000' COMMENT '可用余额',
  `freeze_balance` decimal(20,8) NOT NULL DEFAULT '0.00000000' COMMENT '冻结余额',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`wallet_id`),
  UNIQUE KEY `user_coin` (`user_id`,`coin_id`),
  KEY `user_id` (`user_id`),
  KEY `coin_id` (`coin_id`),
  KEY `address` (`wallet_address`)
) ENGINE=InnoDB AUTO_INCREMENT=1 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `user_wallet_logs` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `user_id` int(10) unsigned NOT NULL DEFAULT '0',
  `s_user_id` int(10) unsigned DEFAULT '0' COMMENT '下级id',
  `account_type` tinyint(1) NOT NULL DEFAULT '1' COMMENT '账户类型(1账户资产 2合约账户)',
  `sub_account` int(11) DEFAULT NULL COMMENT '子账户',
  `coin_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '币种ID',
  `coin_name` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `rich_type` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '资产类型',
  `amount` decimal(20,8) NOT NULL DEFAULT '0.00000000' COMMENT '金额',
  `log_type` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '流水类型',
  `log_note` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '流水描述',
  `before_balance` decimal(20,8) unsigned NOT NULL DEFAULT '0.00000000' COMMENT '变更前余额',
  `after_balance` decimal(20,8) unsigned NOT NULL DEFAULT '0.00000000' COMMENT '变更后余额',
  `logable_id` int(11) DEFAULT NULL,
  `logable_type` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `ts` int(11) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=1 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `user_wallet_recharge` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `user_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '会员ID',
  `username` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '用户名称',
  `coin_id` int(11) NOT NULL,
  `coin_name` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '币名',
  `datetime` int(11) NOT NULL COMMENT '日期',
  `amount` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '数量',
  `status` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT '0' COMMENT '0待审核 1通过 2拒绝',
  `remark` text COLLATE utf8mb4_unicode_ci COMMENT '审核备注',
  `check_time` int(10) unsigned DEFAULT NULL COMMENT '审核时间',
  `address` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '充值地址',
  `txid` varchar(120) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '交易hash',
  `type` tinyint(1) DEFAULT '1' COMMENT '1-在线 2-后台',
  `account_type` tinyint(1) DEFAULT '1',
  `note` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '备注',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=1 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `user_wallet_withdraw` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `user_id` int(10) unsigned NOT NULL DEFAULT '0',
  `username` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '用户名称',
  `address` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '提币地址',
  `address_type` tinyint(1) DEFAULT NULL COMMENT '地址类型',
  `total_amount` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '提币数量',
  `amount` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '实际到账数量',
  `withdrawal_fee` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '手续费',
  `status` tinyint(1) NOT NULL DEFAULT '0' COMMENT '0待审核 1通过 2拒绝',
  `remark` text COLLATE utf8mb4_unicode_ci COMMENT '审核备注',
  `check_time` int(11) DEFAULT NULL COMMENT '审核时间',
  `coin_id` int(11) NOT NULL COMMENT '币种ID',
  `coin_name` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `address_note` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '钱包地址备注比如交易所 或者是什么钱包的地址',
  `datetime` int(11) NOT NULL COMMENT '日期',
  `hash` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=1 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `user_withdrawal_management` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `user_id` int(10) unsigned NOT NULL DEFAULT '0',
  `coin_name` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '用户名称',
  `address_note` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '钱包地址备注比如交易所 或者是什么钱包的地址',
  `address` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '提币地址',
  `datetime` int(11) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=1 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `users` (
  `user_id` int(10) unsigned NOT NULL AUTO_INCREMENT COMMENT '主键',
  `id` int(10) unsigned DEFAULT '0' COMMENT '代理商后台必须字段',
  `name` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '代理商后台必须字段',
  `account` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '主账户',
  `account_type` tinyint(1) DEFAULT NULL COMMENT '账户类型 1手机 2邮箱',
  `username` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '用户名',
  `referrer` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '推荐人ID 这里指代理',
  `pid` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '父级ID',
  `deep` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '推荐关系层级',
  `path` text COLLATE utf8mb4_unicode_ci,
  `country_id` int(11) DEFAULT NULL,
  `country_code` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '国家代号',
  `phone` char(12) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '用户电话',
  `phone_status` tinyint(1) NOT NULL DEFAULT '0',
  `email` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '用户邮箱',
  `email_status` tinyint(1) NOT NULL DEFAULT '0',
  `avatar` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT 'images/yuancang-hub-icon.png' COMMENT '用户头像',
  `google_token` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '谷歌验证',
  `google_status` tinyint(1) NOT NULL DEFAULT '0',
  `second_verify` tinyint(1) NOT NULL DEFAULT '0' COMMENT '是否二次验证',
  `password` varchar(80) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '用户登录密码',
  `payword` varchar(80) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '用户支付密码',
  `invite_code` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '邀请码',
  `purchase_code` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '申购码',
  `user_grade` tinyint(1) NOT NULL DEFAULT '1' COMMENT '用户级别 默认1',
  `user_identity` tinyint(1) NOT NULL DEFAULT '1' COMMENT '用户身份 默认1- 普通用户',
  `is_agency` tinyint(1) NOT NULL DEFAULT '0' COMMENT '是否代理',
  `is_place` tinyint(1) NOT NULL DEFAULT '0' COMMENT '是否渠道商',
  `user_auth_level` tinyint(1) NOT NULL DEFAULT '0' COMMENT '用户认证级别 0未认证 1初级认证 2高级认证',
  `is_system` tinyint(1) NOT NULL DEFAULT '0' COMMENT '是否系统账户',
  `contract_deal` tinyint(1) DEFAULT '0',
  `login_code` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '登录码',
  `status` tinyint(1) NOT NULL DEFAULT '1' COMMENT '用户状态 0冻结 1正常',
  `trade_status` tinyint(1) DEFAULT '1' COMMENT '交易状态 0锁定 1正常',
  `trade_verify` tinyint(1) DEFAULT '0' COMMENT '交易是否密码验证',
  `contract_anomaly` tinyint(1) DEFAULT '0',
  `reg_ip` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '注册ip',
  `last_login_time` datetime DEFAULT NULL COMMENT '登录时间',
  `last_login_ip` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '登录IP',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `remember_token` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `subscribe_rebate_rate` double(10,4) DEFAULT NULL,
  `contract_rebate_rate` double(10,4) DEFAULT NULL,
  `option_rebate_rate` double(10,4) DEFAULT NULL,
  `remark` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`user_id`),
  UNIQUE KEY `username` (`username`),
  KEY `pid` (`pid`)
) ENGINE=InnoDB AUTO_INCREMENT=1 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `wallet_collection` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `symbol` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'symbol',
  `from` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'from',
  `amount` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '数量',
  `to` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'to',
  `txid` varchar(120) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '交易hash',
  `datetime` int(11) DEFAULT NULL COMMENT '日期',
  `note` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '备注',
  `status` tinyint(1) DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `wallet_info` (
  `id` int(3) NOT NULL AUTO_INCREMENT,
  `name` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '名称',
  `address` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '地址',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=1 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `xy_bank` (
  `id` int(11) NOT NULL COMMENT 'xy_bank',
  `bank_name` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `ispb` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `code_number` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `nome_extenso` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `createtime` datetime DEFAULT NULL,
  `status` tinyint(1) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

