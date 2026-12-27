#!/bin/bash

source ~/.profile

PKGS=(
  golang.org/x/tools/gopls
  github.com/muqsitnawaz/mq
  golang.org/x/vuln/cmd/govulncheck
  github.com/go-delve/delve/cmd/dlv
  github.com/posener/complete/gocomplete
  github.com/peco/peco/cmd/peco
  github.com/justjanne/powerline-go
  github.com/sqls-server/sqls
)

for pkg in "${PKGS[@]}"; do
  echo "updating $pkg"
  go install "${pkg}@latest"
done
