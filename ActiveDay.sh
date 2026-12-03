#!/usr/bin/env bash

set -euo pipefail

cd "$(dirname "$0")" || exit 1
git pull origin master --rebase || true

UUID=$(uuidgen)
DATE_STR=$(date +"%Y-%m-%d-%H-%M")
MSG="每日活跃打卡   ${DATE_STR}"

Active_log="./Active-${DATE_STR}.json"

sed -e "s|{uuid}|${UUID}|g" \
    -e "s|{YYYY-MM-DD-HH}|${DATE_STR}|g" \
    -e "s|{GitHub_Active_Day_MSG}|${MSG}|g" \
    Module.json > "${Active_log}"

echo "${DATE_STR} 已生成打卡日志文件: ${Active_log}" >> ./logs.log

sleep 5
git add "${Active_log}" ./logs.log
git commit -m "chore: 打卡日志文件 ${DATE_STR}" || true
git push origin master || true

sleep 5
rm -f "${Active_log}"
echo "${DATE_STR} 已移除打卡日志文件: ${Active_log}" >> ./logs.log

sleep 5
git add -u "${Active_log}" ./logs.log
git commit -m "chore: 移除打卡日志文件，保持仓库整洁" || true
git push origin master || true

