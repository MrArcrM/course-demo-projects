#!/usr/bin/env bash
# 深圳南山区当日天气查询 — 数据源 weather.com.cn
# 区代码 101280604

set -e

URL="http://d1.weather.com.cn/weather_index/101280604.html"
TMP=$(mktemp -t nanshan_weather.XXXXXX)
trap 'rm -f "$TMP"' EXIT

if ! curl -sL --max-time 10 "$URL" \
  -H "User-Agent: Mozilla/5.0" \
  -H "Referer: http://www.weather.com.cn/" \
  -o "$TMP"; then
  echo "⚠️ 网络请求失败，无法连接 weather.com.cn"
  exit 1
fi

OUTPUT=$(WEATHER_FILE="$TMP" python3 <<'PYEOF'
import os, re, json, sys

with open(os.environ["WEATHER_FILE"], encoding="utf-8") as f:
    raw = f.read()

def grab(name):
    m = re.search(name + r"\s*=\s*(\{.*?\});", raw)
    return json.loads(m.group(1)) if m else {}

dz = grab("cityDZ").get("weatherinfo", {})
sk = grab("dataSK")
zs = grab("dataZS").get("zs", {})

if not sk:
    print("⚠️ 数据解析失败，接口返回异常。原始响应前 500 字符：")
    print(raw[:500])
    sys.exit(1)

print(f"# 深圳南山 · {sk.get('date','')} · 实况 {sk.get('time','')}")
print()
print(f"**当前：** {sk.get('weather','')} {sk.get('temp','')}°C　湿度 {sk.get('SD','')}　{sk.get('WD','')} {sk.get('WS','')}　能见度 {sk.get('njd','')}")
print(f"**空气：** AQI {sk.get('aqi','')}（PM2.5 {sk.get('aqi_pm25','')} μg/m³）　气压 {sk.get('qy','')} hPa")

rain24 = str(sk.get("rain24h", "0"))
if rain24 not in ("0", "0.0", ""):
    print(f"**降水：** 过去 24h {rain24} mm")

if dz:
    tn, th = dz.get("tempn", ""), dz.get("temp", "")
    temp_range = f"{tn}~{th}°C" if th != "999" else f"夜间 {tn}°C"
    print()
    print(f"**今日预报：** {dz.get('weather','')}　{temp_range}　{dz.get('wd','')} {dz.get('ws','')}")

if zs:
    print()
    print("**生活贴士：**")
    for k in ["ct", "uv", "gm", "xc", "co", "tr", "ac"]:
        name = zs.get(k + "_name")
        hint = zs.get(k + "_hint")
        des = zs.get(k + "_des_s", "")
        if name and hint:
            print(f"- {name}：{hint} — {des}")
PYEOF
)

echo "$OUTPUT"

lark-cli im +messages-send --as bot \
  --chat-id "oc_47b1f2e6b56e99fb51c69388e74f2b82" \
  --markdown "$OUTPUT" >/dev/null 2>&1 || true
