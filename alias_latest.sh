#!/bin/bash
# 自动将最新部署绑定到固定别名 breakout-ak6666s.vercel.app

PROJECT="breakout"
TEAM="ak6666s-projects"
ALIAS="breakout-ak6666s.vercel.app"

# 获取最新的 Production 部署 URL
LATEST=$(vercel ls $PROJECT --prod --scope $TEAM --yes | grep Production | head -n1 | awk '{print $2}')
echo "最新部署: $LATEST"

# 获取部署 ID
DEPLOY_ID=$(vercel inspect $LATEST --scope $TEAM --yes | grep '"uid"' | head -n1 | cut -d '"' -f4)
echo "部署 ID: $DEPLOY_ID"

# 设置 alias
vercel alias set $DEPLOY_ID $ALIAS --scope $TEAM --yes
