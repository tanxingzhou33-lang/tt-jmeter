#!/bin/bash
# 从 tiktok-order-api jmeter 目录同步文件到当前仓库并提交

# 源目录
SOURCE_DIR="/c/jms/jmsbr/yl-jmsbr-ccm-tiktok-order-api/jmeter"
# 目标目录（脚本所在目录）
TARGET_DIR="$(cd "$(dirname "$0")" && pwd)"

echo "=== 同步 JMeter 文件 ==="
echo "源目录: ${SOURCE_DIR}"
echo "目标目录: ${TARGET_DIR}"
echo ""

# 检查源目录是否存在
if [ ! -d "${SOURCE_DIR}" ]; then
    echo "错误: 源目录不存在 - ${SOURCE_DIR}"
    exit 1
fi

# 复制文件（排除隐藏文件和目录）
cp -v "${SOURCE_DIR}"/* "${TARGET_DIR}/"

if [ $? -ne 0 ]; then
    echo "错误: 文件复制失败"
    exit 1
fi

echo ""
echo "=== 复制完成，检查变更 ==="

# 进入目标目录
cd "${TARGET_DIR}"

# 查看变更状态
git status

# 检查是否有变更
if [ -z "$(git status --porcelain)" ]; then
    echo "没有文件变更，无需提交"
    exit 0
fi

echo ""
echo "=== 暂存并提交 ==="
git add -A
git status

# 生成提交信息（带时间戳）
COMMIT_MSG="sync: 同步 jmeter 测试文件 ($(date '+%Y-%m-%d %H:%M:%S'))"

git commit -m "${COMMIT_MSG}"

if [ $? -ne 0 ]; then
    echo "错误: git commit 失败"
    exit 1
fi

echo ""
echo "=== 提交成功 ==="
echo "提交信息: ${COMMIT_MSG}"
echo ""
echo "如需推送到远程，请手动执行: git push"
