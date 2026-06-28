set -e
set -o pipefail
npm init -y
npm install express
git add -A
git commit -m "chore: initialize Express.js application with npm"
