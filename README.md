# Shelf

家庭库存小工具：记录家里有什么、放在哪里、什么时候过期、什么快用完了。

## 文件说明
- `index.html`：App 本体
- `manifest.json`、`icon-192.png`、`icon-512.png`：让手机可以“添加到主屏幕”
- `sw.js`：没网的时候也能打开

- `config.js`：填 Supabase 的网址和 key
- `setup.sql`：在 Supabase 里运行一次，建数据表（不用上传到 GitHub，上传了也没关系）

## 目前版本（第 2 阶段）
- 用邮箱 + 密码登录（账号由你在 Supabase 里创建）
- 家人共用一份清单，改动几秒内同步到所有手机
- 添加家人：① Authentication > Users > Add user 建账号（勾选 Auto Confirm User）；② Table Editor > members 表 > Insert row，填他的邮箱
- 扫描收据和照片还没有接上（第 3 阶段）
