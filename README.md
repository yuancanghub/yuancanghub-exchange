# 源仓HUB · 后端与 PC 源码

**来源：源仓HUB**  
**官网：https://yuancanghub.com**

本仓库公开后端和 PC 前端源码，包含现有的品牌替换、页面按需加载、行情空数据保护及图片缺失处理。项目源文件中同样保留 `来源：源仓HUB | https://yuancanghub.com` 注释；原作者和第三方版权声明继续保留，详见 [NOTICE.md](NOTICE.md)。

## 目录

| 路径 | 内容 |
| --- | --- |
| `backend/` | Laravel 6 后端、Dcat 管理后台、行情采集与 WebSocket 源码 |
| `pc/` | Vue 2 / Webpack 3 的 PC 前端源码 |
| `backend/database/schema/mysql.sql` | 122 张表的空结构，不包含线上记录 |
| `tests/` | PC 路由加载、登录限制及行情参数保护的回归检查 |

本次范围为后端和 PC；不包含 H5、代理端、编译产物、依赖目录、线上配置、账号密码、钱包密钥、用户资料或原始数据库备份。

## 本地准备

这是一个使用旧版依赖的源码发布，需要自行完成业务配置。参考运行环境为 PHP 7.4、MySQL 8、Redis、MongoDB；PHP 扩展需要 `pdo_mysql`、`bcmath`、`gmp`、`gd`、`zip`、`pcntl`、`sockets`、`mongodb` 等。采集进程建议在 Linux 下运行。

### 后端

```sh
cd backend
cp .env.example .env
composer install
php artisan key:generate
php artisan jwt:secret
```

配置 `.env` 中的数据库、Redis 及服务地址，新建一个空数据库，然后导入结构：

```sh
mysql -u YOUR_DB_USER -p YOUR_DATABASE < database/schema/mysql.sql
php artisan storage:link
php artisan admin:publish --force
php artisan serve --host=127.0.0.1 --port=8000
```

Web 服务的根目录应为 `backend/public/`。生产环境请使用 Nginx/PHP-FPM，并通过同域反向代理将 PC 的 `/api` 请求转发到后端。

空结构没有默认管理员、菜单、币种、交易对、平台参数或余额。包含真实数据的旧 seed 已排除；不要直接执行 `db:seed` 或对已导入结构再执行全部旧迁移。首次部署需自行初始化这些业务设置与权限；不会提供线上管理员密码或通用默认密码。

钱包、短信、邮件、交易所接口和翻译服务默认没有凭据。需要使用时，填写 `.env.example` 中对应的变量。RSA 密钥采用 PEM 文件路径配置，文件应存放在 Web 根目录外；法币服务使用独立的 `LEGAL_RSA_*` 配置与商户标识。部署回调默认关闭，只有配置 `DEPLOY_WEBHOOK_TOKEN` 并提交匹配令牌时才会执行。

完成业务初始化后，可按需启动后台进程：

```sh
php artisan queue:work
php artisan workerman option start --d
php artisan workerman swap start --d
```

采集程序位于 `backend/public/exchange/`、`backend/public/swap/` 和 `backend/public/binance/`。按使用的数据源选择运行，避免重复启动；定时结算等业务任务应在确认业务配置后单独启用。

### PC 前端

现有依赖包含 `node-sass 4`，编译使用 Node.js **14.21.3**。不要直接换用较新的 Node.js 而不升级依赖。

```sh
cd pc
npm ci
npm run dev
# 生产构建
npm run build
```

开发地址默认 `http://localhost:8080`，`/api` 代理默认指向 `http://localhost:8000`。调整地址时，检查 `pc/config/index.js`、`pc/src/index.html` 以及 `pc/src/api/` 中的 HTTP/WebSocket 配置。PC 发布版不自动跳转到另一个 H5 网站。

回归检查：

```sh
node tests/pc-routes-test.js
node tests/pc-coin-info-test.js
```

上述检查在仓库根目录执行，需先安装 PC 依赖。构建输出位于 `pc/dist/`，不会提交到仓库。

### TradingView 图表库

保留图表接入代码，但不包含 `charting_library` 专有文件及旧的 `tv.js` 库副本。TradingView 官方明确禁止将该库放入公开仓库：[官方安装及分发说明](https://www.tradingview.com/charting-library-docs/latest/quick-start/)。

需要图表功能时，请自行取得许可与对应版本，将授权库放入 `pc/static/Kline/charting_library/`，确保该目录中有接入代码使用的 `charting_library.min.js`、`static/` 等资源，再重新构建。没有安装授权库时，图表不可用；前端编译通过不代表图表运行依赖齐全。该目录已加入忽略规则，请勿提交授权文件。

## 许可与使用范围

项目代码按 [MIT](LICENSE) 发布，已有的第三方文件遵循各自原有许可，见 [NOTICE.md](NOTICE.md)。

旧版 PHP、Node.js 和依赖的长期维护升级不在本次发布范围内。本仓库未完成完整安全审计，也没有附带生产数据或完成全新数据库下的交易业务验收；部署到生产前需自行验证权限、资金流程和服务配置。
