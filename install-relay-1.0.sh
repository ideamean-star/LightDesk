#!/usr/bin/env bash
# 轻控中继 Linux 安装入口。仅从指定 GitHub Release 下载，校验通过后才会请求安装权限。
set -euo pipefail
umask 077
export PATH=/usr/sbin:/usr/bin:/sbin:/bin
fail() { printf '%s\n' "$*" >&2; exit 1; }
[[ $(uname -s) == Linux ]] || fail '请在独立 Linux 服务器上运行。'
for tool in curl sha256sum mktemp tar gzip; do
  command -v "$tool" >/dev/null || fail "缺少命令 $tool，请先安装。"
done
elevate=()
if (( EUID != 0 )); then
  command -v sudo >/dev/null || fail '请使用有 sudo 权限的用户或 root。'
  elevate=(sudo)
fi
mode=install
if [[ ${1:-} == --check ]]; then mode=check; shift; fi
(( $# <= 1 )) || fail '用法  bash install-relay-1.0.sh [--check] [公网IPv4]'
ip=${1:-}
pkg='lightdesk-relay-1.0-linux.tar.gz'
digest='a851c355e83cbf0a13a09b1177d890fa4b0f925a167b923b9a0dff5bd5189b8d'
url='https://github.com/ideamean-star/LightDesk/releases/download/relay-v1.0.0/lightdesk-relay-1.0-linux.tar.gz'
tmp=$(mktemp -d /tmp/lightdesk-relay.XXXXXXXX)
cleanup() { rm -rf -- "$tmp"; }
trap cleanup EXIT
trap 'exit 130' HUP INT TERM
cd "$tmp"
printf '正在从 GitHub 下载轻控中继 1.0…\n'
curl -q -fSL --proto '=https' --proto-redir '=https' --connect-timeout 15 --retry 2 --max-time 300 --max-filesize 10485760 --output "$pkg" "$url" || fail '下载失败，未安装。请检查服务器到 GitHub 的网络。'
printf '%s  %s\n' "$digest" "$pkg" | sha256sum -c --status - || fail '发行包校验失败，已停止。'
tar --no-same-owner --no-same-permissions -xzf "$pkg"
cd lightdesk-relay
sha256sum -c --status SHA256SUMS || fail '文件校验失败，已停止。'
if [[ -z $ip ]]; then
  printf '校验通过。请输入这台服务器的公网 IPv4 地址，然后按回车。\n'
  read -r ip || fail '未收到地址，安装已取消。'
fi
[[ $ip =~ ^[0-9]{1,3}(\.[0-9]{1,3}){3}$ ]] || fail '需要填写公网 IPv4 地址。'
"${elevate[@]}" bash ./install.sh --check "$ip"
if [[ $mode == install ]]; then
  "${elevate[@]}" bash ./install.sh "$ip"
fi
