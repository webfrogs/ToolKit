#!/bin/bash
set -e

if [[ $(uname -s) == Linux ]] && command -v apt >/dev/null 2>&1; then
  sudo apt update
  sudo apt install -y binutils gcc
fi

bash < <(curl -s -S -L https://raw.githubusercontent.com/moovweb/gvm/master/binscripts/gvm-installer)
