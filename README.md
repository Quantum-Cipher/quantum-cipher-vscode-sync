# Quantum Cipher VS Code Sync

A secure, privacy-focused VS Code settings synchronization tool that puts you in control.

## What it Does

1. **Secure Settings Sync**: Safely syncs your VS Code settings using fine-grained access tokens
2. **Encrypted Backups**: Creates encrypted backups of your settings
3. **Privacy Controls**: You choose what gets synced and shared
4. **Access Management**: Separate tokens for different operations (sync, profile, etc.)

## Key Features

- 🔐 Fine-grained permission system
- 🔄 Incremental syncing
- 🗄️ Encrypted backups
- 📝 Secure logging
- 🎛️ Configurable security levels

## Directory Structure

```
~/quantum-cipher/
├── sync/           # Synced settings
├── backup/         # Encrypted backups
├── logs/           # Secure logs
└── credentials.env # Access tokens (private)

~/.config/quantum-cipher/
└── credentials.env # Private configuration
```

## Security Features

- Separate tokens for different operations
- Optional encryption for backups
- Secure logging with sensitive data redaction
- Strict file permissions
- Workspace integrity verification

## Getting Started

1. Clone this repository
2. Generate fine-grained GitHub tokens
3. Configure credentials.env
4. Run sync_settings.sh

## Privacy First

- No telemetry
- No automatic uploads
- You control what gets shared
- Local-first approach

## License

MIT License - Feel free to use and modify!

