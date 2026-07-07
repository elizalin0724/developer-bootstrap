#!/bin/zsh
set -e

echo "==> [4/6] Setting SSH for GitHub"

SSH_KEY="$HOME/.ssh/id_ed25519"

mkdir -p "$HOME/.ssh"
chmod 700 "$HOME/.ssh"

if [[ ! -f "$SSH_KEY" ]]; then
  ssh-keygen -t ed25519 -C "eliza.lin@hdrenewables.com" -f "$SSH_KEY" -N ""
  echo "✔ SSH key generated"
else
  echo "✔ SSH key already exists"
fi

touch "$HOME/.ssh/config"

if ! grep -q "Host github.com" "$HOME/.ssh/config"; then
  cat >> "$HOME/.ssh/config" <<'CONFIG'

Host github.com
  HostName github.com
  User git
  IdentityFile ~/.ssh/id_ed25519
  AddKeysToAgent yes
  UseKeychain yes
CONFIG
fi

eval "$(ssh-agent -s)" >/dev/null
ssh-add --apple-use-keychain "$SSH_KEY" >/dev/null 2>&1 || true

set +e
ssh -T git@github.com >/tmp/github-ssh-check.log 2>&1
ssh_status=$?
set -e

if grep -q "successfully authenticated" /tmp/github-ssh-check.log; then
  echo "✔ GitHub SSH authenticated"
  exit 0
fi

echo "⚠ 請把下面 SSH Public Key 加到 GitHub"
echo "GitHub → Settings → SSH and GPG keys → New SSH key"
echo ""
cat "$SSH_KEY.pub"
echo ""
echo "加完後按 Enter 繼續..."
read

set +e
ssh -T git@github.com >/tmp/github-ssh-check.log 2>&1
ssh_status=$?
set -e

if grep -q "successfully authenticated" /tmp/github-ssh-check.log; then
  echo "✔ GitHub SSH authenticated"
else
  echo "✖ GitHub SSH 尚未驗證成功"
  cat /tmp/github-ssh-check.log
  exit 1
fi
