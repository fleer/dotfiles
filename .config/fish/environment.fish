# Set default editor
set -gx EDITOR "bob run nightly"

# Set Claude Code to OLLAMA
set -g ANTHROPIC_AUTH_TOKEN ollama  
set -g ANTHROPIC_BASE_URL http://localhost:11434

# Do not track me
set -g DO_NOT_TRACK true

# OpenSpec
set -g OPENSPEC_TELEMETRY 0
