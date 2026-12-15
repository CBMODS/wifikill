#!/data/data/com.termux/files/usr/bin/bash
echo "=== ESTADO INICIAL LIMPIO ==="
am force-stop net.ponury.wifikill >/dev/null 2>&1
pkill -9 wfk >/dev/null 2>&1
iptables -D FORWARD -j wifikill_fwd >/dev/null 2>&1
iptables -F wifikill_fwd >/dev/null 2>&1
iptables -X wifikill_fwd >/dev/null 2>&1
echo 0 > /proc/sys/net/ipv4/ip_forward 2>/dev/null
sleep 2
echo "0" > /data/data/net.ponury.wifikill/wifikill.stop 2>/dev/null
echo "wfk state cleaned"

echo
echo "=== TAP ON ==="
am start -n net.ponury.wifikill/.wifikill >/dev/null 2>&1
sleep 7
input tap 242 49
sleep 12
echo "toggle:"
uiautomator dump /sdcard/ui.xml >/dev/null 2>&1
cat /sdcard/ui.xml 2>/dev/null | tr '>' '>\n' | grep -oE 'b_start"[^/]*checked="[^"]*"'
echo "wfk proc:"
ps -A | grep ' wfk' || echo 'no wfk'

echo
echo "=== VERIFICAR IPTABLES ==="
iptables -S wifikill_fwd 2>&1
echo "--forward--"
iptables -S FORWARD 2>&1 | head -2
echo "ipfwd:"
cat /proc/sys/net/ipv4/ip_forward 2>&1

echo
echo "=== VERIFICAR PROCESOS DEL SERVICE ==="
ps -A | grep net.ponury.wifikill
