#!/usr/bin/env bash
# 轻控中继 Linux 安装入口。仅从指定 GitHub Release 下载，校验通过后才会请求安装权限。
set -euo pipefail
umask 077
export PATH=/usr/sbin:/usr/bin:/sbin:/bin
die() { printf '%s\n' "$*" >&2; exit 1; }
[[ $(uname -s) == Linux ]] || die '请在独立 Linux 服务器上运行。'
for tool in curl sha256sum mktemp tar gzip; do
  command -v "$tool" >/dev/null || die "缺少命令 $tool，请先安装。"
done
elevate=()
if (( EUID != 0 )); then
  command -v sudo >/dev/null || die '请使用有 sudo 权限的用户或 root。'
  elevate=(sudo)
fi
mode=install
if [[ ${1:-} == --check ]]; then mode=check; shift; fi
(( $# <= 2 )) || die '用法  bash install-relay-1.1.sh [--check] [公网IPv4 [端口]]'
ip=${1:-}
valid_port() { [[ $1 =~ ^[1-9][0-9]{0,4}$ ]] && (( 10#$1 <= 65535 )); }
unit=/etc/systemd/system/lightdesk-relay.service
current_port=443
if [[ -f $unit && ! -L $unit ]] && grep -Fxq '# LightDesk standalone v1' "$unit"; then
  installed=$(sed -n 's/^Environment=LIGHTDESK_RELAY_PORT=//p' "$unit")
  if [[ -n $installed ]]; then
    valid_port "$installed" || die '现有中继端口配置无效，请先检查服务。'
    current_port=$installed
  fi
fi
if (( $# == 2 )); then
  port=$2
  valid_port "$port" || die '请输入 1 到 65535 之间的数字端口。'
else
  while true; do
    printf '请输入中继 TCP 端口号（直接回车使用默认值 %s）: ' "$current_port"
    IFS= read -r port || die '未收到端口，已取消。'
    port=${port:-$current_port}
    valid_port "$port" && break
    echo '端口无效，请输入 1 到 65535 之间的整数，不要加前导零。' >&2
  done
fi
if [[ -z $ip ]]; then
  printf '请输入这台服务器的公网 IPv4 地址: '
  IFS= read -r ip || die '未收到地址，已取消。'
fi
[[ $ip =~ ^[0-9]{1,3}(\.[0-9]{1,3}){3}$ ]] || die '需要填写公网 IPv4 地址。'
pkg='lightdesk-relay-1.1-linux.tar.gz'
digest='fd07719bd8ed8d3739b2b44add323f0d1869e2406638e23d4f490bd23c9c0fcf'
url='https://github.com/ideamean-star/LightDesk/releases/download/relay-v1.1.0/lightdesk-relay-1.1-linux.tar.gz'
tmp=$(mktemp -d /tmp/lightdesk-relay.XXXXXXXX)
cleanup() { rm -rf -- "$tmp"; }
trap cleanup EXIT
trap 'exit 130' HUP INT TERM
cd "$tmp"
printf '正在从 GitHub 下载轻控中继 1.1…\n'
curl -q -fSL --proto '=https' --proto-redir '=https' --connect-timeout 15 --retry 2 --max-time 300 --max-filesize 10485760 --output "$pkg" "$url" || die '下载失败，未安装。请检查服务器到 GitHub 的网络。'
printf '%s  %s\n' "$digest" "$pkg" | sha256sum -c --status - || die '发行包校验失败，已停止。'
tar --no-same-owner --no-same-permissions -xzf "$pkg"
cd lightdesk-relay
sha256sum -c --status SHA256SUMS || die '文件校验失败，已停止。'
"${elevate[@]}" bash ./install.sh --check "$ip" "$port"
if [[ $mode == install ]]; then
  "${elevate[@]}" bash ./install.sh "$ip" "$port"
fi
