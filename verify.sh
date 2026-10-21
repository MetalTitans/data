#!/bin/sh
# Check unit files for legal designs: Metal Titans' unit verifier
# (tools/verify_unit.gd), as verify.txt describes.
#
#   ./verify.sh <file> [<file> ...] [--options <UnitVerifierOptions.xml>] [--out <report>]
#
# Files may be given relative to where you are. The game is looked for at
# ../metal-titans, beside this folder; METAL_TITANS points elsewhere, and
# GODOT names the Godot executable (else the game's own, else godot4 or godot
# on the PATH). Exits 0 when every file is valid, 1 otherwise.

here=$(cd "$(dirname "$0")" && pwd)
project=${METAL_TITANS:-"$here/../metal-titans"}
if [ ! -f "$project/project.godot" ]; then
	echo "Metal Titans not found at $project (set METAL_TITANS to its folder)"
	exit 1
fi
project=$(cd "$project" && pwd)

if [ -z "$GODOT" ]; then
	for candidate in "$project/godot" "$project/godot.x86_64" "$project/Godot.app/Contents/MacOS/Godot"; do
		if [ -x "$candidate" ]; then
			GODOT=$candidate
			break
		fi
	done
fi
if [ -z "$GODOT" ]; then
	GODOT=$(command -v godot4 || command -v godot)
fi
if [ -z "$GODOT" ]; then
	echo "Godot not found (set GODOT to the executable)"
	exit 1
fi
if [ $# -eq 0 ]; then
	echo "usage: verify.sh <file> [<file> ...] [--options <UnitVerifierOptions.xml>] [--out <report>]"
	exit 1
fi

# Every file named as a full path, since Godot runs from the game's folder.
full() {
	case "$1" in
		/*) printf '%s\n' "$1" ;;
		*) printf '%s/%s\n' "$(pwd)" "$1" ;;
	esac
}

count=$#
i=0
while [ "$i" -lt "$count" ]; do
	arg=$1
	shift
	i=$((i + 1))
	case "$arg" in
		--options | --out)
			set -- "$@" "$arg" "$(full "$1")"
			shift
			i=$((i + 1))
			;;
		--*)
			set -- "$@" "$arg"
			;;
		*)
			set -- "$@" "$(full "$arg")"
			;;
	esac
done

# Godot's own start-up lines are left out; the verdicts are what is shown,
# and the verifier's exit code is the script's.
log=$(mktemp)
"$GODOT" --headless --path "$project" --script res://tools/verify_unit.gd -- "$@" >"$log" 2>/dev/null
status=$?
grep -E '^(VALID|INVALID|REFUSED|UNKNOWN|NOTE|usage| {2})' "$log"
rm -f "$log"
exit "$status"
