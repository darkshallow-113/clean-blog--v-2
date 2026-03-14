# 启用 GitHub Pages - 详细步骤

## 步骤 1: 访问仓库设置
1. 打开浏览器，访问: `https://github.com/darkshallow-113/clean-blog`
2. 点击仓库顶部的 **"Settings"** 选项卡

## 步骤 2: 找到 Pages 设置
1. 在左侧边栏中，找到并点击 **"Pages"**
2. 如果你看不到 "Pages"，可能需要向下滚动

## 步骤 3: 配置部署源
在 "Build and deployment" 部分：

1. **Source**: 选择 **"Deploy from a branch"**
2. **Branch**: 选择 **"main"** 分支
3. **Folder**: 选择 **"/ (root)"**（根目录）

配置应该看起来像这样：
```
Source: Deploy from a branch
Branch: main
Folder: / (root)
```

## 步骤 4: 保存设置
1. 点击 **"Save"** 按钮
2. 等待 GitHub 处理你的更改（通常几秒钟）

## 步骤 5: 等待部署完成
1. 保存后，你会看到一个消息："Your site is ready to be published at..."
2. GitHub Pages 开始构建你的网站
3. 构建过程通常需要 **1-2 分钟**
4. 你可以刷新页面查看状态

## 步骤 6: 验证部署
1. 当部署完成时，你会看到一个绿色的提示框
2. 显示你的网站 URL: `https://darkshallow-113.github.io/clean-blog/`
3. 点击该链接访问你的网站

## 预期结果
- 网站 URL: `https://darkshallow-113.github.io/clean-blog/`
- 备用 URL: `https://darkshallow-113.github.io/clean-blog/index.html`

## 故障排除

### 如果看不到 "Pages" 选项
- 确保你拥有仓库的管理员权限
- 检查仓库是否是公开的（GitHub Pages 对私有仓库有限制）

### 如果部署失败
1. 检查 Actions 选项卡中的部署日志
2. 确保 `index.html` 文件在根目录
3. 检查是否有构建错误

### 如果网站显示 404
1. 等待几分钟后重试
2. 清除浏览器缓存
3. 尝试使用无痕模式访问

### 如果样式或图片不显示
1. 检查浏览器开发者工具控制台
2. 确保文件路径正确
3. 检查 `assets/` 目录是否存在

## 高级选项（可选）

### 自定义域名
1. 在 Pages 设置中找到 "Custom domain"
2. 输入你的域名（如 `blog.yourdomain.com`）
3. 按照提示配置 DNS 记录

### 强制 HTTPS
1. 在 Pages 设置中启用 "Enforce HTTPS"
2. 这需要几分钟时间生效

### 使用自定义主题
GitHub Pages 支持 Jekyll 主题，但你的静态网站不需要额外配置。

## 完成后的操作
1. 测试所有页面功能
2. 分享你的网站链接
3. 考虑添加 Google Analytics 等分析工具

## 需要帮助？
- GitHub Pages 文档: https://docs.github.com/pages
- 检查仓库的 Actions 日志
- 在浏览器中按 F12 打开开发者工具查看错误