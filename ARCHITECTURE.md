# 🎙️ Voice-to-Action — Architecture Complète

## Vue d'ensemble

```
┌─────────────────┐     ┌──────────────────┐     ┌─────────────────┐
│  Message Vocal  │────▶│  OpenClaw        │────▶│  Whisper API    │
│  (Telegram)     │     │  (File Handler)  │     │  (Transcription)│
└─────────────────┘     └──────────────────┘     └─────────────────┘
                                                          │
                                                          ▼
┌─────────────────┐     ┌──────────────────┐     ┌─────────────────┐
│  Réponse Agent  │◀────│  Agent Principal │◀────│  Texte          │
│  (Texte)        │     │  (Action)        │     │  Transcrit      │
└─────────────────┘     └──────────────────┘     └─────────────────┘
```

## Flux de données

### 1. Réception du vocal (Telegram)
- L'utilisateur envoie un message vocal sur Telegram
- OpenClaw reçoit le fichier audio (format .ogg)
- Le fichier est temporairement stocké sur le VPS

### 2. Transcription (Whisper API)
- Le skill `voice-handler` est appelé
- Le script `transcribe.sh` envoie l'audio à OpenAI Whisper
- La transcription est retournée en texte

### 3. Action (Agent)
- Le texte transcrit est traité comme un message normal
- L'agent comprend la demande et exécute l'action
- La réponse est envoyée à l'utilisateur

## Configuration requise

### Clés API
- `OPENAI_API_KEY` — Pour Whisper et GPT
- Déjà configurée dans `~/.openclaw/workspace/.env.openai`

### Scripts
- `~/.openclaw/workspace/skills/voice-handler/scripts/transcribe.sh`
- `~/.openclaw/workspace/skills/voice-handler/scripts/process_voice.sh`

### Intégration OpenClaw
Pour que les messages vocaux soient automatiquement traités, il faut configurer un **hook** ou **middleware** dans OpenClaw qui :
1. Détecte les messages de type `voice`
2. Télécharge le fichier audio
3. Appelle le script de transcription
4. Passe le texte à l'agent

## Commandes vocales supportées

### Exemples de phrases

| Commande vocale | Action déclenchée |
|-----------------|-------------------|
| "Envoie-moi le brief quotidien" | Génération et envoi du brief IA |
| "Résume mes emails non lus" | Lecture Gmail + synthèse |
| "Lance une veille sur l'IA" | Web search + résumé |
| "Crée une tâche pour demain" | Ajout dans le système de tâches |
| "Quelle est la météo à Paris ?" | Skill weather |
| "Appelle le skill X" | Exécution du skill demandé |

## Fichiers créés

```
~/.openclaw/workspace/skills/voice-handler/
├── SKILL.md                          # Documentation
├── scripts/
│   ├── transcribe.sh                 # Transcription Whisper API
│   └── process_voice.sh              # Traitement complet vocal
└── logs/
    └── voice.log                     # Logs des transcriptions
```

## Prochaines étapes

1. ✅ Scripts de transcription créés
2. ⏳ Configurer le hook Telegram pour détecter les vocaux
3. ⏳ Tester avec un vrai message vocal
4. ⏳ Optimiser la latence si nécessaire

## Notes techniques

- Format Telegram : OGG Opus
- Latence Whisper API : ~2-3s pour 30s audio
- Coût Whisper : ~$0.006/minute
- Précision français : ~95%
