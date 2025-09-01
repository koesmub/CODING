git clone https://github.com/koesmub/CODING.git
cd CODING
mkdir -p .codex
printf '#!/usr/bin/env bash\nset -e\npython -m pip install -U pip || true\n[ -f requirements.txt ] && pip install -r requirements.txt || true\n' > .codex/setup.sh
git add .codex/setup.sh
git update-index --chmod=+x .codex/setup.sh
echo "pandas==2.2.2" > requirements.txt
git add requirements.txt
git commit -m "chore: add Codex bootstrap"
git push
