#!/bin/bash
# 一键部署作品集到 GitHub Pages
# 用法：先在本机执行 gh auth login 登录，然后运行： bash deploy.sh <你的GitHub用户名>

set -e
USERNAME=${1:-""}
REPO="int6140-eportfolio"

if [ -z "$USERNAME" ] || [ "$USERNAME" = "你的GitHub用户名" ]; then
  echo "用法: bash deploy.sh 你的GitHub用户名"
  exit 1
fi

echo "=== 作品集部署到 GitHub Pages ==="
echo "仓库: $USERNAME/$REPO"
echo ""

# 检查 gh 是否登录
if ! gh auth status >/dev/null 2>&1; then
  echo "尚未登录 GitHub，请先运行： gh auth login"
  echo "按提示用浏览器完成登录后再运行本脚本。"
  exit 1
fi

cd "$(dirname "$0")"

# 确保分支名为 main
git init -q
git branch -M main 2>/dev/null || true
git add .
git commit -q -m "Initial ePortfolio commit" || echo "（无新变更，跳过提交）"

# 创建远程仓库并推送
if gh repo view "$USERNAME/$REPO" >/dev/null 2>&1; then
  echo "仓库已存在，直接推送..."
  git remote remove origin 2>/dev/null || true
  git remote add origin "https://github.com/$USERNAME/$REPO.git"
  git push -u origin main
else
  echo "创建新仓库并推送..."
  gh repo create "$USERNAME/$REPO" --public --source=. --remote=origin --push
fi

echo ""
echo "=== 开启 GitHub Pages ==="
sleep 3
# 用 gh api 开启 Pages（source 用 JSON 参数）
gh api -X PUT "repos/$USERNAME/$REPO/pages" \
  -f 'build_type=legacy' \
  -F 'source[branch]=main' \
  -F 'source[path]=/' 2>/dev/null \
  && echo "GitHub Pages 已开启" \
  || echo "自动开启失败，请到仓库 Settings → Pages 手动开启（Source 选 main / root）"

echo ""
echo "============================================"
echo "完成！公开链接："
echo "  https://$USERNAME.github.io/$REPO/"
echo "首次部署需等 1-3 分钟生效，请用无痕窗口测试。"
echo "============================================"
