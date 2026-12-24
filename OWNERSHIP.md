# 网站账号、权限及源代码交付清单

## 平台账号（全部为网站所有者本人账号）
- [ ] Cloudflare：账号邮箱 ____；Pages 项目名 ____（优先 jiushou.pages.dev）
- [ ] Supabase：账号邮箱 ____；组织 jiushou；项目 jiushou
- [ ] Cloudinary：账号邮箱 ____；Cloud name ____
- [ ] GitHub：账号 ____；仓库 jiushou-website

## 后台权限
- [ ] 后台地址：网站地址/#/admin
- [ ] 管理员邮箱：____（密码由所有者自设，不记录在此）
- [ ] 可自己改密码（Supabase Authentication → Users）
- [ ] 产品增删改/发布/下架/草稿、分类、图片上传、首页与联系方式设置

## 源代码
- [ ] index.html 前台+后台单页应用
- [ ] config.js 配置（仅公开 anon key，无真实密钥）
- [ ] supabase-schema.sql 数据库结构+RLS权限
- [ ] logo.svg 品牌标志、hero.jpg 首页图
- [ ] DEPLOY.md 部署教程

## 验收
- [ ] 自己能登录四个平台
- [ ] 自己能加/改/删产品并在前台看到同步
- [ ] 自己能上传/删除产品照片
- [ ] 自己能改首页宣传语与联系方式
- [ ] 自己能导出备份、重新部署
- [ ] 不依赖开发者个人账号
