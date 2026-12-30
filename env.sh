# Source this file before agent or shell video work:
#   source /Users/youwen/Projects/videoclaw/env.sh

export AGENTIC_VIDEO_ROOT="/Users/youwen/Projects/videoclaw"
export COMFYUI_GRAPH_ROOT="/Users/youwen/Projects/ComfyUI"

# Prefer the fuller FFmpeg build without replacing the default ffmpeg formula.
export PATH="/opt/homebrew/opt/ffmpeg-full/bin:${PATH}"
export PATH="${HOME}/.local/bin:${PATH}"
export PATH="${AGENTIC_VIDEO_ROOT}/bin:${PATH}"
export PATH="${AGENTIC_VIDEO_ROOT}/.venv/bin:${PATH}"
export PATH="${AGENTIC_VIDEO_ROOT}/remotion/node_modules/.bin:${PATH}"

# DaVinci Resolve Studio scripting
export RESOLVE_SCRIPT_API="/Library/Application Support/Blackmagic Design/DaVinci Resolve/Developer/Scripting"
export RESOLVE_SCRIPT_LIB="/Applications/DaVinci Resolve/DaVinci Resolve.app/Contents/Libraries/Fusion/fusionscript.so"
export PYTHONPATH="${RESOLVE_SCRIPT_API}/Modules/:${PYTHONPATH:-}"

# OpenColorIO helpers from Homebrew
if [ -f /opt/homebrew/share/ocio/setup_ocio.sh ]; then
  # setup_ocio.sh is POSIX sh; source from zsh/bash.
  . /opt/homebrew/share/ocio/setup_ocio.sh
fi
