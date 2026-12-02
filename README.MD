# ActiveDay

个人打卡工具  
利用简单的脚本编写一些东西，然后利用 *`crontab`* 定时任务


## 打卡模板
打卡模板  
`Module.json`
```json
{
    "title": "{uuid}",
    "date": "{YYYY-MM-DD-HH}",
    "msg": "{GitHub_Active_Day_MSG}"
}

```
## 打卡工具
打卡工具  
`ActiveDay.sh`
```sh
#!/usr/bin/env bash

set -euo pipefail

cd "$(dirname "$0")" || exit 1
git pull origin master --rebase || true

UUID=$(uuidgen)
DATE_STR=$(date +"%Y-%m-%d-%H-%M")
MSG="每日活跃打卡   ${DATE_STR}"

mkdir -p ./logs
sed -e "s|{uuid}|${UUID}|g" \
    -e "s|{YYYY-MM-DD-HH}|${DATE_STR}|g" \
    -e "s|{GitHub_Active_Day_MSG}|${MSG}|g" \
    Module.json > "./logs/Active-${DATE_STR}.json"

echo "${DATE_STR} 已生成打卡日志文件: ./logs/Active-${DATE_STR}.json" >> ./logs.log

sleep 5
git add "./logs/Active-${DATE_STR}.json" ./logs.log
git commit -m "chore: 打卡日志文件 ${DATE_STR}" || true
git push origin master || true

sleep 5
rm -f "./logs/Active-${DATE_STR}.json"
echo "${DATE_STR} 已移除打卡日志文件" >> ./logs.log

sleep 5
git add -u ./logs
git add ./logs.log
git commit -m "chore: 移除打卡日志文件，保持仓库整洁" || true
git push origin master || true

```