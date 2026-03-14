#!/bin/bash

# 测试 GitHub Pages 部署脚本

echo "=== 测试 GitHub Pages 部署 ==="

# 预期的 GitHub Pages URL
GITHUB_URL="https://darkshallow-113.github.io/clean-blog/"
ALTERNATE_URL="https://darkshallow-113.github.io/clean-blog/index.html"

echo "测试 URL 1: $GITHUB_URL"
echo "测试 URL 2: $ALTERNATE_URL"
echo ""

# 检查 curl 是否可用
if ! command -v curl &> /dev/null; then
    echo "警告: curl 未安装，无法进行网络测试。"
    echo "请手动访问以上 URL 测试你的网站。"
    exit 0
fi

# 测试函数
test_url() {
    local url=$1
    local name=$2
    
    echo "测试 $name..."
    echo "URL: $url"
    
    # 使用 curl 测试，设置超时和只获取头部信息
    response=$(curl -s -o /dev/null -w "%{http_code}" --connect-timeout 10 "$url")
    
    if [ "$response" = "200" ]; then
        echo "✅ 成功: HTTP 200 OK"
        echo "   网站应该正常工作。"
        return 0
    elif [ "$response" = "404" ]; then
        echo "❌ 失败: HTTP 404 Not Found"
        echo "   可能的原因:"
        echo "   - GitHub Pages 尚未部署完成"
        echo "   - 仓库设置不正确"
        echo "   - 文件路径错误"
        return 1
    elif [ "$response" = "000" ]; then
        echo "⚠️  超时或无法连接"
        echo "   可能的原因:"
        echo "   - 网络连接问题"
        echo "   - 网站尚未发布"
        echo "   - DNS 解析问题"
        return 2
    else
        echo "⚠️  其他 HTTP 状态码: $response"
        return 3
    fi
}

# 测试两个 URL
echo ""
echo "开始测试..."
echo ""

test_url "$GITHUB_URL" "主 URL"
result1=$?
echo ""

test_url "$ALTERNATE_URL" "备用 URL"
result2=$?
echo ""

# 总结
echo "=== 测试总结 ==="
if [ $result1 -eq 0 ] || [ $result2 -eq 0 ]; then
    echo "🎉 恭喜！你的 GitHub Pages 网站似乎可以访问。"
    echo ""
    echo "下一步操作:"
    echo "1. 在浏览器中打开: $GITHUB_URL"
    echo "2. 测试所有功能:"
    echo "   - 页面加载"
    echo "   - 样式显示"
    echo "   - 图片加载"
    echo "   - JavaScript 功能"
    echo "3. 分享你的网站链接"
else
    echo "😟 测试未通过。可能需要:"
    echo ""
    echo "1. 检查 GitHub Pages 设置:"
    echo "   - 访问 https://github.com/darkshallow-113/clean-blog/settings/pages"
    echo "   - 确保配置为: Branch: main, Folder: / (root)"
    echo ""
    echo "2. 等待部署完成:"
    echo "   - GitHub Pages 部署通常需要 1-5 分钟"
    echo "   - 检查 Actions 选项卡查看部署状态"
    echo ""
    echo "3. 手动测试:"
    echo "   - 直接在浏览器中访问以上 URL"
    echo "   - 使用无痕模式避免缓存问题"
fi

echo ""
echo "=== 本地测试 ==="
echo "如果你想在本地测试网站:"
echo "1. 确保在 clean-blog 目录中"
echo "2. 运行: python3 -m http.server 8000"
echo "3. 在浏览器访问: http://localhost:8000"
echo "4. 这可以验证网站文件本身是否正常"

echo ""
echo "=== 故障排除 ==="
echo "如果遇到问题，请检查:"
echo "1. GitHub 仓库的 Actions 日志"
echo "2. 浏览器开发者工具控制台 (F12)"
echo "3. 确保所有文件已提交并推送到 main 分支"
echo "4. 等待几分钟后重试"