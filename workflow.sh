#!/usr/bin/env bash
# Run once from the repo root, on main: bash workflow.sh
set -e

echo 'print("Hello")' > app.py
git add app.py && git commit -m "Add app" && git push origin main

git switch -c feature/welcome
echo 'print("Welcome to my app")' > app.py
git commit -am "Add welcome message" && git push -u origin feature/welcome

git switch main
git switch -c feature/name
echo 'print("Hello, Vijaya Kumar")' > app.py
git commit -am "Add name greeting" && git push -u origin feature/name

gh pr create --base main --head feature/welcome --title "Add welcome message" --body "Adds a welcome message."
gh pr comment feature/welcome --body "Checked the change. Looks good."
gh pr merge feature/welcome --merge

# feature/name now conflicts with main
gh pr create --base main --head feature/name --title "Add name greeting" --body "Adds my name to the greeting."
git fetch origin
git merge origin/main || true
echo 'print("Welcome to my app, Vijaya Kumar")' > app.py
git add app.py && git commit -m "Resolve merge conflict" && git push
gh pr merge feature/name --merge

git switch main && git pull origin main
git tag -a v1.0.0 -m "First release"
git push origin v1.0.0
git log --oneline --graph --all
