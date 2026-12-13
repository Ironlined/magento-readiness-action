#!/usr/bin/env bash
set -euo pipefail
root=$(realpath -e -- "$GITHUB_WORKSPACE")
[[ -n "$STORE_PATH" && "$STORE_PATH" != /* && "$DEST_PHP" =~ ^[0-9]+\.[0-9]+\.[0-9]+$ ]] || exit 2
target=$(realpath -e -- "$root/$STORE_PATH")
[[ "$target" == "$root" || "$target" == "$root/"* ]] || exit 2
cd "$RUNNER_TEMP"
work=$(mktemp -d ./ironlined.XXXXXXXX)
cd "$work"
export COMPOSER_HOME="$PWD/.composer"
export GIT_TERMINAL_PROMPT=0
unset COMPOSER COMPOSER_AUTH COMPOSER_VENDOR_DIR COMPOSER_BIN_DIR
commit=b5571b294c957b7dc40e73ae19d9c9920c3c14d5
git init -q
git fetch -q --depth=1 https://github.com/Ironlined/magento-readiness.git "$commit"
git checkout -q --detach "$commit"
test "$(git rev-parse HEAD)" = "$commit"
composer install --no-interaction --no-scripts --no-plugins --no-dev --prefer-dist --no-progress
php bin/ironlined-magento check "$target" --php="$DEST_PHP"
