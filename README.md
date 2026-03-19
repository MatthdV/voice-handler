# 🎙️ Voice Handler

[![Bash](https://img.shields.io/badge/Bash-5.0+-blue.svg)](https://www.gnu.org/software/bash/)
[![License](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)

Voice-to-action system for Telegram. Transcribe voice messages and execute commands.

## 🎯 Features

- **Voice Transcription** : OpenAI Whisper API
- **Command Execution** : Natural language to actions
- **Multi-language** : French, English support
- **Telegram Integration** : Native voice message handling

## 🚀 Usage

```bash
# Transcribe audio file
./scripts/transcribe.sh audio.ogg --language fr

# Process voice message
./scripts/process_voice.sh <audio_url> <chat_id>
```

## 🏗️ Architecture

```
Voice Message → Download → Whisper API → Transcription → Action
```

## 📋 Example Commands

| Voice Command | Action |
|---------------|--------|
| "Envoie le brief quotidien" | Generate daily briefing |
| "Résume mes emails" | Gmail summary |
| "Quel temps à Paris?" | Weather check |
| "Lance une recherche" | Web search |

## 🔧 Configuration

```bash
export OPENAI_API_KEY="sk-..."
export TELEGRAM_BOT_TOKEN="..."
```

## 👨‍💻 Auteur

**Matthieu de Villele** - Automation & AI Engineer
- Portfolio: [matthieudevillele.com](https://matthieudevillele.com)
- LinkedIn: [linkedin.com/in/matthieu-devillele](https://linkedin.com/in/matthieu-devillele)

---

*Part of the AI Automation Toolkit.*
