#!/usr/bin/env bash

git config --global core.excludesfile '~/.dotfiles/configs/git/gitignore_global'
git config --global rebase.autosquash true
git config --global user.name "Matt Bond"
git config --global user.email "matt+git@codefire.io"
git config --global pull.ff only
git config --global init.defaultBranch main
git config --global gpg.format ssh
git config --global commit.gpgsign true
git config --global gpg.ssh.program /Applications/1Password.app/Contents/MacOS/op-ssh-sign
git config --global user.signingkey "ssh-rsa AAAAB3NzaC1yc2EAAAADAQABAAACAQDAW0P9eT1S/yYYCrXXfoP1iWXBgxmkNd4p99UD6OjqM64DDlRe0yb0RCAL35JWmNzu9wqCmhg0/VSbsyJFVaX1fbH5ea36A4H68VZbIWzUtA6UspPuBVluRlhIlviocg6eQ6Jf6DjLnk8neK6vYZWHpOLukgyJhkNhpCi31zc3P7KpQHV5YW8alqq87nrM9JNEtyHiS+Odhxb3u52YOusy3/04Z82nCXiQWkjsx0PhyP9nVFtJTv57tk3B9XcIula6Wto6AgMX68CK0WFtxMTu5Ogck7tyKBSsjBnwYavEALkl7JIiVq/h4V7sRV6ZWO7UadA8IfTGlgOqvWm1Vo0wRFQKvJWv3KyhqzqjIDzhLdK5lCpemSJRxM7ksoOFAOXb77T8xWalSXQjhHGR5Ahelosz4IGrkAVEoshD56O2OYdC0IIkrrLYLHK51hJRt9qrTG99O3WdXZIcbZdUeCgNIB/V5DxR8oQ4AaoF5Bju8aTNikBsfdGQ9umEO+lTvDmUtXooCHMDb/pB4FbMAfJpwdCWB9I8vcxawvD3La/4kzdvzxxF18I+udmLuVywJ11Lb/Sj/4axx9C6JRsehcdJ8PQzOUtJMgY09FIrTXogJ699jUBB/YGxLN0Z9C/4aEQYW2C5q1gXuaxIYZOuUYdjNHs8IPyrjblLZ2+pl2Selw=="
git config --global alias.force "push --force-with-lease"
git config --global rerere.enable true
git config --global merge.conflictstyle zdiff3

gh config set git_protocol ssh
