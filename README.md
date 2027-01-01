# Homebrew packages by maralski

| Package | What it is |
|---|---|
| [dory2-metal](https://github.com/maralski/dory2-metal) | Runs NVIDIA's Nemotron-Labs-Dory2.0-4B on the GPU of a Mac with Apple silicon: a command-line program and an API server |
| [dramatis](https://github.com/maralski/dramatis) | A menu bar app that gives every coding agent its own voice: spoken reports from Claude Code and Codex, made on your Mac |
| [pi-media](https://github.com/maralski/pi-media) | Discover movies and TV shows and track aria2 downloads in a terminal chat on Apple silicon |

```bash
brew install maralski/tap/dory2-metal
```

```bash
dory pull
```

`dory pull` downloads the model (8.2 GB, of which 4 GB stay).

```bash
brew install --cask maralski/tap/dramatis
```

dramatis needs a voice model (3 GB): `brew install hf && hf download inclusionAI/Ming-3.0-tts-0.5B`.

```bash
brew install maralski/tap/pi-media
pi-media doctor
pi-media
```

Choose your Movies and TV folders and streaming country on first launch. Run `pi-media --man` for the manual.
