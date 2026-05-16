#!/usr/bin/env bash
# 将本地 firefly-blog 推送到你自己的 GitHub 仓库（首次需先在 GitHub 创建空仓库或安装 gh）
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
cd "$ROOT"

GITHUB_USER="${GITHUB_USER:-Dawn2019}"
GITHUB_REPO="${GITHUB_REPO:-firefly-blog}"
BRANCH="${BRANCH:-master}"

ORIGIN_HTTPS="https://github.com/${GITHUB_USER}/${GITHUB_REPO}.git"
ORIGIN_SSH="git@github.com:${GITHUB_USER}/${GITHUB_REPO}.git"

echo "==> 目标仓库: ${GITHUB_USER}/${GITHUB_REPO} (分支: ${BRANCH})"

# 保留上游主题远端
if ! git remote get-url upstream &>/dev/null; then
	if git remote get-url origin 2>/dev/null | grep -q 'CuteLeaf/Firefly'; then
		git remote rename origin upstream
		echo "已将原 origin 重命名为 upstream"
	fi
fi

# 设置你的 origin（优先 SSH，可用 USE_HTTPS=1 强制 HTTPS）
if [[ "${USE_HTTPS:-0}" == "1" ]]; then
	git remote remove origin 2>/dev/null || true
	git remote add origin "$ORIGIN_HTTPS" 2>/dev/null || git remote set-url origin "$ORIGIN_HTTPS"
else
	git remote remove origin 2>/dev/null || true
	git remote add origin "$ORIGIN_SSH" 2>/dev/null || git remote set-url origin "$ORIGIN_SSH"
fi

echo "==> 当前远端:"
git remote -v

# 若已安装 gh 且已登录，可自动创建空仓库
if command -v gh &>/dev/null && gh auth status &>/dev/null; then
	echo "==> 使用 gh 创建仓库（若已存在会跳过）..."
	gh repo create "${GITHUB_USER}/${GITHUB_REPO}" --private --source=. --remote=origin --push 2>/dev/null || \
	gh repo create "${GITHUB_USER}/${GITHUB_REPO}" --public --source=. --remote=origin --push 2>/dev/null || true
fi

echo "==> 推送代码..."
if git push -u origin "${BRANCH}"; then
	echo ""
	echo "完成: https://github.com/${GITHUB_USER}/${GITHUB_REPO}"
	exit 0
fi

echo ""
echo "推送失败。请按顺序检查："
echo "  1. 在 GitHub 网页新建空仓库（不要勾选 README）: https://github.com/new"
echo "     仓库名: ${GITHUB_REPO}，所有者: ${GITHUB_USER}"
echo "  2. 本机已配置 SSH 公钥: https://github.com/settings/keys"
echo "     或使用 HTTPS: USE_HTTPS=1 ./scripts/push-to-github.sh"
echo "  3. 再执行: git push -u origin ${BRANCH}"
exit 1
