# Homebrew Tap

This tap contains the following apps:

| App | Description | Project |
| --- | --- | --- |
| `mg` | Lightweight terminal text editor with Emacs keybindings | [troglobit/mg](https://github.com/troglobit/mg) |
| `kg` | Lightweight UTF-8 terminal text editor with Emacs keybindings | [troglobit/kg](https://github.com/troglobit/kg) |
| `lagom` | Offline terminal EPUB reader | [shytikov/lagom](https://github.com/shytikov/lagom) |
| `epub2txt2` | Command-line utility for extracting text from EPUB documents | [kevinboone/epub2txt2](https://github.com/kevinboone/epub2txt2) |

## Install

Install either app directly:

```sh
brew install shytikov/tap/mg
brew install shytikov/tap/kg
brew install shytikov/tap/lagom
brew install shytikov/tap/epub2txt2
```

The latest Lagom release is installed by default. To install Lagom `1.0.0`, use:

```sh
brew install shytikov/tap/lagom@1.0
```

Or add the tap once, then install one or both apps by name:

```sh
brew tap shytikov/tap
brew install mg kg lagom epub2txt2
```

To install both with [Homebrew Bundle](https://docs.brew.sh/Brew-Bundle-and-Brewfile), add this to a `Brewfile`:

```ruby
tap "shytikov/tap"
brew "mg"
brew "kg"
brew "lagom"
brew "epub2txt2"
```

For more information, run `brew help` or see the [Homebrew documentation](https://docs.brew.sh).
