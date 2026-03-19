#!/bin/bash
# ──────────────────────────────────────────────────
# Voice Handler — Process Telegram Voice Messages
# Usage: ./process_voice.sh <audio_url> [chat_id]
# ──────────────────────────────────────────────────

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
AUDIO_URL="${1:-}"
CHAT_ID="${2:-}"

if [ -z "$AUDIO_URL" ]; then
    echo "❌ Usage: $0 <audio_url> [chat_id]" >&2
    exit 1
fi

# Create temp directory
TEMP_DIR=$(mktemp -d)
trap "rm -rf $TEMP_DIR" EXIT

echo "🎙️  Traitement du message vocal..."
echo "   URL: $AUDIO_URL"

# Download audio file
AUDIO_FILE="$TEMP_DIR/voice.ogg"
if ! curl -s -L "$AUDIO_URL" -o "$AUDIO_FILE" 2>/dev/null; then
    echo "❌ Erreur: Impossible de télécharger l'audio" >&2
    exit 1
fi

FILE_SIZE=$(stat -f%z "$AUDIO_FILE" 2>/dev/null || stat -c%s "$AUDIO_FILE" 2>/dev/null || echo "0")
echo "   Téléchargé: $FILE_SIZE bytes"

# Transcribe
TRANSCRIPT=$(bash "$SCRIPT_DIR/transcribe.sh" "$AUDIO_FILE" --language fr 2>/dev/null | grep -A1 "📝 Transcription:" | tail -1)

if [ -z "$TRANSCRIPT" ]; then
    echo "❌ Erreur: Transcription échouée" >&2
    exit 1
fi

echo ""
echo "✅ Message transcrit:"
echo "   \"$TRANSCRIPT\""
echo ""

# Log for debugging
echo "[$(date -Iseconds)] Voice message from $CHAT_ID: $TRANSCRIPT" >> "$SCRIPT_DIR/../logs/voice.log" 2>/dev/null || true

# Output the transcript for the agent to process
echo "$TRANSCRIPT"
