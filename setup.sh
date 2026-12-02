#!/usr/bin/env bash
# Set up this analysis folder: create .venv, activate it, install requirements.txt.
#
#   source setup.sh     # recommended: you stay inside the .venv afterwards
#   ./setup.sh          # also works, but activate yourself afterwards:
#                       #   source .venv/bin/activate
#
# Safe to run again: an existing .venv is reused and requirements are updated.

# --- Where is this script, and was it sourced or executed? ---------------
if [ -n "$ZSH_VERSION" ]; then
    eval '_setup_dir="${${(%):-%x}:A:h}"'
    case "$ZSH_EVAL_CONTEXT" in *:file*) _setup_sourced=1 ;; *) _setup_sourced=0 ;; esac
elif [ -n "$BASH_VERSION" ]; then
    _setup_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
    if [ "${BASH_SOURCE[0]}" != "$0" ]; then _setup_sourced=1; else _setup_sourced=0; fi
else
    echo "Please run this script with bash or zsh." >&2
    return 1 2>/dev/null || exit 1
fi

_setup_main() {
    cd "$_setup_dir" || return 1

    # 1. Find Python 3.9 or newer
    local python=""
    for candidate in python3 python; do
        if command -v "$candidate" >/dev/null 2>&1 &&
           "$candidate" -c 'import sys; sys.exit(sys.version_info < (3, 9))' 2>/dev/null; then
            python="$candidate"
            break
        fi
    done
    if [ -z "$python" ]; then
        echo "❌ Python 3.9 or newer not found. Install it from https://www.python.org/downloads/" >&2
        return 1
    fi
    echo "✔ Using $("$python" --version)"

    # 2. Create the virtual environment
    if [ -d .venv ]; then
        echo "✔ .venv already exists, reusing it"
    else
        echo "→ Creating .venv"
        "$python" -m venv .venv || { echo "❌ Could not create .venv" >&2; return 1; }
    fi

    # 3. Enter the virtual environment
    # shellcheck disable=SC1091
    source .venv/bin/activate || { echo "❌ Could not activate .venv" >&2; return 1; }
    echo "✔ Activated .venv"

    # 4. Install everything in requirements.txt
    echo "→ Installing requirements (this includes solarkit from GitHub)"
    python -m pip install --quiet --upgrade pip 2>/dev/null || echo "  (could not upgrade pip, continuing)"
    if ! python -m pip install --upgrade -r requirements.txt; then
        echo "❌ Installing requirements failed." >&2
        echo "   Can you reach GitHub over SSH? Test with: ssh -T git@github.com" >&2
        return 1
    fi

    # 5. Check that the SDK is importable
    python -c "import solarkit" || { echo "❌ solarkit installed but cannot be imported" >&2; return 1; }
    echo "✔ solarkit installed: $(python -m pip show solarkit 2>/dev/null | awk '/^Version:/ {print $2}')"
}

if _setup_main; then
    echo ""
    if [ "$_setup_sourced" = 1 ]; then
        echo "🎉 Ready! You are inside the .venv. Try: python homeowner_quote.py"
    else
        echo "🎉 Ready! Now activate the environment in your terminal:"
        echo "     source .venv/bin/activate"
        echo "   (Next time, run 'source setup.sh' to do this automatically.)"
    fi
    _setup_status=0
else
    _setup_status=1
    if [ "$_setup_sourced" = 1 ] && [ -n "$VIRTUAL_ENV" ]; then deactivate 2>/dev/null; fi
fi

unset -f _setup_main
unset _setup_dir _setup_sourced
return "$_setup_status" 2>/dev/null || exit "$_setup_status"
