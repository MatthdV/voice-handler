---
name: voice-handler
description: Handle voice messages from Telegram (and other channels), transcribe them using OpenAI Whisper API, and route the transcribed text to the agent for action. Enables voice-to-action workflows where users speak naturally and the agent executes commands. Use when receiving voice messages, audio files, or when setting up voice interaction capabilities.
---

# Voice Handler — Voice-to-Action

Transcribe les messages vocaux et exécute les actions demandées.

## Architecture

```
Voice Message (Telegram) → Download → Whisper API → Transcription → Agent Action
```

## Configuration

### 1. API Key OpenAI
Déjà configurée via `OPENAI_API_KEY` ou dans `~/.openclaw/openclaw.json`.

### 2. Script de transcription

```bash
# Transcrire un fichier audio
bash ~/.openclaw/workspace/skills/voice-handler/scripts/transcribe.sh /path/to/audio.ogg
```

### 3. Workflow complet

Quand un message vocal arrive :
1. Télécharger le fichier audio
2. Transcrire avec Whisper API
3. Envoyer le texte transcrit à l'agent
4. L'agent exécute l'action demandée

## Utilisation

### Transcription manuelle
```bash
bash ~/.openclaw/workspace/skills/voice-handler/scripts/transcribe.sh audio.ogg
```

### Intégration automatique
Le handler détecte automatiquement les messages vocaux sur Telegram et les transcrit.

## Modèle Whisper

- **Modèle** : `whisper-1` (dernier modèle OpenAI)
- **Langue** : Auto-détectée (français supporté nativement)
- **Format supportés** : ogg, mp3, m4a, wav, webm

## Exemples de commandes vocales

- *"Envoie-moi le brief quotidien"* → Déclenche le brief IA
- *"Résume mes emails non lus"* → Lecture/synthèse Gmail
- *"Lance une recherche sur les dernières news IA"* → Web search
- *"Crée une tâche pour demain : appeler le client X"* → Création tâche

## Notes

- Les transcriptions sont conservées dans les logs pour traçabilité
- La latence est ~2-3 secondes pour un message de 30 secondes
- Le français est reconnu avec ~95% de précision
