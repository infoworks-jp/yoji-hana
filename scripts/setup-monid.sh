#!/usr/bin/env bash
set -euo pipefail

if ! command -v monid >/dev/null 2>&1; then
  echo "Installing Monid CLI..."
  curl -fsSL https://monid.ai/install.sh | bash
fi

echo
monid --version

echo
cat <<'EOF'
Next steps:
1. Create a Monid API key in the Monid dashboard.
2. Run this command locally, replacing the placeholder:

   monid keys add --label main --key YOUR_MONID_API_KEY

3. Verify discovery without spending money:

   monid discover -q "Seedance 2.0 image to video" --limit 5

Do not paste the API key into GitHub, AGENTS.md, prompts, screenshots, or chat logs.
EOF
