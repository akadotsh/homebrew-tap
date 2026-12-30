# akadotsh/homebrew-tap

Personal [Homebrew](https://brew.sh) tap for packages maintained by `akadotsh`.

## Usage

Install a formula directly:

```sh
brew install akadotsh/tap/<formula>
```

Or tap the repository first:

```sh
brew tap akadotsh/tap
brew install <formula>
```

### Voxital

```sh
brew install akadotsh/tap/voxital
```

### Local Diff

```sh
brew install akadotsh/tap/local-diff
```

Upgrade:

```sh
brew upgrade local-diff
```

Uninstall:

```sh
brew uninstall local-diff
```

Untap (optional):

```sh
brew untap akadotsh/tap
```

## Available Formulas

| Formula | Description | Platform |
| --- | --- | --- |
| `local-diff` | Graphical Git diff reviewer for any shell or coding agent | macOS 14+ (Apple Silicon) |
| `voxital` | Local push-to-talk dictation from your terminal | macOS (Apple Silicon) |

## Adding a Formula

1. Add a new Ruby formula file under `Formula/<name>.rb` using standard Homebrew formula conventions (versioned release URL, SHA-256 checksum, platform constraints, and a `test do` block).
2. Validate locally before publishing:
   ```sh
   brew style akadotsh/tap/<name>
   brew audit --strict akadotsh/tap/<name>
   brew install akadotsh/tap/<name>
   brew test akadotsh/tap/<name>
   ```
3. Document the new formula in the table above.
