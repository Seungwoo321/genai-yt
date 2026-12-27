set -euo pipefail

expected=$(node -p "require('./package.json').version")
cd "$1"
node --version
node_modules/.bin/genai-yt --help
actual=$(node_modules/.bin/genai-yt --version)
if [[ "$actual" != "$expected" ]]; then
  echo "Expected CLI $expected, got $actual" >&2
  exit 1
fi
node --input-type=module <<'JS'
import assert from 'node:assert/strict';
import { extractVideoId } from 'genai-yt';
assert.equal(extractVideoId('https://youtu.be/abcdefghijk'), 'abcdefghijk');
JS
