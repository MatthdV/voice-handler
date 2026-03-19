#!/bin/bash
# ──────────────────────────────────────────────────
# Voice Handler — Transcription Whisper API
# Usage: ./transcribe.sh <audio_file> [--language fr]
# ──────────────────────────────────────────────────

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

# Get API key
if [ -n "${OPENAI_API_KEY:-}" ]; then
    API_KEY="$OPENAI_API_KEY"
elif [ -f "$HOME/.openclaw/workspace/.env.openai" ]; then
    API_KEY=$(grep "OPENAI_API_KEY" "$HOME/.openclaw/workspace/.env.openai" | cut -d= -f2)
elif [ -f "$HOME/.config/openai/api_key" ]; then
    API_KEY=$(cat "$HOME/.config/openai/api_key")
else
    echo "❌ Erreur: OPENAI_API_KEY non trouvée" >&2
    echo "Configure-la via: export OPENAI_API_KEY=sk-..." >&2
    exit 1
fi

# Parse arguments
AUDIO_FILE=""
LANGUAGE=""

while [[ $# -gt 0 ]]; do
    case "$1" in
        --language|-l)
            LANGUAGE="$2"
            shift 2
            ;;
        --help|-h)
            echo "Usage: $0 <audio_file> [--language fr]"
            echo ""
            echo "Options:"
            echo "  --language, -l    Language code (fr, en, etc.)"
            echo "  --help, -h        Show this help"
            echo ""
            echo "Supported formats: ogg, mp3, m4a, wav, webm"
            exit 0
            ;;
        *)
            if [ -z "$AUDIO_FILE" ]; then
                AUDIO_FILE="$1"
            fi
            shift
            ;;
    esac
done

if [ -z "$AUDIO_FILE" ] || [ ! -f "$AUDIO_FILE" ]; then
    echo "❌ Erreur: Fichier audio non trouvé: $AUDIO_FILE" >&2
    exit 1
fi

# Detect file extension
EXT="${AUDIO_FILE##*.}"
echo "🎙️  Transcription en cours... (${EXT})"

# Build curl command
CURL_ARGS=(
    -s
    -X POST
    "https://api.openai.com/v1/audio/transcriptions"
    -H "Authorization: Bearer $API_KEY"
    -H "Content-Type: multipart/form-data"
    -F "file=@$AUDIO_FILE"
    -F "model=whisper-1"
)

# Add language if specified
if [ -n "$LANGUAGE" ]; then
    CURL_ARGS+=(-F "language=$LANGUAGE")
fi

# Execute transcription
RESPONSE=$(curl "${CURL_ARGS[@]}")

# Check for errors
if echo "$RESPONSE" | grep -q '"error"'; then
    echo "❌ Erreur API:"
    echo "$RESPONSE" | python3 -m json.tool 2>/dev/null || echo "$RESPONSE"
    exit 1
fi

# Extract text
TRANSCRIPT=$(echo "$RESPONSE" | python3 -c "import sys,json; print(json.load(sys.stdin).get('text',''))" 2>/dev/null)

if [ -z "$TRANSCRIPT" ]; then
    echo "❌ Erreur: Pas de transcription reçue"
    echo "Réponse brute: $RESPONSE"
    exit 1
fi

echo ""
echo "📝 Transcription:"
echo "================"
echo "$TRANSCRIPT"
echo "================"
