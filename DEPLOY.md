# 就手 JIU SHOU 官网免费部署教程

全程免费、不绑卡、不自动扣费：Cloudflare Pages + Supabase Free + Cloudinary Free + GitHub Free。

## 第1步：Supabase 数据库
1. 打开 supabase.com，用自己的账号进入项目 jiushou。
2. 左侧 SQL Editor → New query，把 `supabase-schema.sql` 全文粘贴 → Run。
3. Authentication → Users → Add user，填管理员邮箱和密码（自己保存，不要发给任何人），勾选 Auto Confirm。
4. Settings → API，复制 Project URL 和 anon public key。

## 第2步：Cloudinary 图片
1. 打开 cloudinary.com 控制台，记下 Cloud name。
2. Settings → Upload → Upload presets → Add upload preset，Signing mode 选 **Unsigned**，保存 preset 名称。

## 第3步：填配置
打开 `config.js`，填入 SUPABASE_URL、SUPABASE_ANON_KEY、CLOUDINARY_CLOUD_NAME、CLOUDINARY_UPLOAD_PRESET。
注意：anon key 是公开钥匙，可以放前端；**service_role 密钥绝不能填进网站**。

## 第4步：上传 GitHub
1. github.com 新建仓库 jiushou-website（Public 或 Private 均可）。
2. Upload files，把本文件夹全部文件上传（index.html 在根目录）。

## 第5步：Cloudflare Pages 部署
1. dash.cloudflare.com → Workers & Pages → Create → Pages → Connect to Git，选 jiushou-website 仓库。
2. Project name 优先填 `jiushou`（网址 jiushou.pages.dev）；被占用依次试 `jiushou-brand`、`jiushouofficial`。
3. Framework preset 选 None，Build command 留空，Output directory 填 `/`。
4. Save and Deploy，等部署完成打开网址验证。
5. 也可以不用 GitHub：Create → Pages → Upload assets，直接拖入本文件夹文件。

## 第6步：后台使用
打开 网站地址/#/admin，用第1步建的管理员邮箱密码登录。添加产品 → 状态选「发布」→ 保存，前台立即显示；选「下架」前台隐藏；「草稿」不公开。图片点上传自动存 Cloudinary。

## 免费额度与用量监控
- Cloudflare Pages Free：静态托管、免费 HTTPS，流量额度充足。
- Supabase Free：500MB 数据库；长期约一周无访问项目会暂停，进控制台点 Restore 恢复，数据不丢。建议每周打开一次网站。
- Cloudinary Free：每月有免费存储/流量额度，后台 Dashboard 可看用量。
- 每月在各平台控制台看一次 Usage；不绑卡就不会自动扣费，超额只会暂停服务。

## 备份
Supabase → Table Editor 可导出 CSV；后台定期把产品数据另存。代码在 GitHub 仓库，随时可重新部署。
