#!/bin/bash
# Checks everything `make` needs, and reports all the problems in one go.

cd "$(dirname "$0")/.." || exit 1
failed=0

ok()   { echo "[ OK ] $1"; }
fail() { echo "[FAIL] $1"; echo "       fix: $2"; failed=1; }

need() {
	if command -v "$1" >/dev/null; then ok "$1"; else fail "$1 is missing" "$2"; fi
}

need python3 "sudo apt-get install python3"

wanted=$(cat .nvmrc)
if ! command -v node >/dev/null; then
	fail "node is missing" "install nvm (https://github.com/nvm-sh/nvm), then run: nvm install"
else
	current=$(node -p process.versions.node)
	# Same major version, and at least the minor/patch in .nvmrc
	if [ "${current%%.*}" = "${wanted%%.*}" ] &&
		[ "$(printf '%s\n' "$wanted" "$current" | sort -V | head -1)" = "$wanted" ]; then
		ok "node $current"
	else
		fail "node $current found, $wanted or a later ${wanted%%.*}.x is needed" "nvm install"
	fi
fi

if command -v yarn >/dev/null; then
	case "$(yarn --version 2>/dev/null)" in
		1.*) ok "yarn 1.x" ;;
		*) fail "yarn 1.x is needed" "npm install -g yarn@1.22.22" ;;
	esac
else
	fail "yarn is missing" "npm install -g yarn@1.22.22"
fi

if [ -n "$DISPLAY$WAYLAND_DISPLAY" ]; then
	ok "display"
else
	fail "no display, and some tests open a visible browser" "sudo apt-get install xvfb, then run: xvfb-run -a make"
fi

exit $failed
