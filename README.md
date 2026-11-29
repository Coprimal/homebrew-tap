<div align="center">
  <img src="https://raw.githubusercontent.com/Coprimal/brand/main/assets/logo_tight.png" width="80" alt="Coprimal logo" />
  <h1>Coprimal Homebrew Tap</h1>
  <p>Install <a href="https://coprimal.dev">Coprimal</a> apps on macOS with <a href="https://brew.sh">Homebrew</a>.<br />By devs. For devs. Still devs.</p>
  <p>
    <a href="https://coprimal.dev">Website</a> ·
    <a href="https://github.com/Coprimal">GitHub</a> ·
    <a href="https://github.com/Coprimal/brand">Brand assets</a>
  </p>
</div>

## Install

```sh
brew install --cask coprimal/tap/<app>
```

Homebrew adds the tap the first time, and installing by the full name (`coprimal/tap/<app>`)
trusts that cask ([tap trust](https://docs.brew.sh/Tap-Trust)). To trust the whole tap instead:
`brew trust coprimal/tap`.

## Apps

| App | Install | Description | Requirements |
| --- | --- | --- | --- |
| <img src="https://raw.githubusercontent.com/Coprimal/Histq/main/assets/logo_512.png" width="20" alt="" /> [Histq](https://histq.coprimal.dev) | `brew install --cask coprimal/tap/histq` | A native macOS git client that drives the git you already have. | macOS 15+, Apple silicon, git 2.36+ |
| <img src="https://raw.githubusercontent.com/Coprimal/CmdTab/main/assets/logo.png" width="20" alt="" /> [CmdTab](https://github.com/Coprimal/CmdTab) | `brew install --cask coprimal/tap/cmdtab` | Cmd+Tab between windows, not apps. | macOS 15+, Apple silicon |
| <img src="https://raw.githubusercontent.com/Coprimal/Dblore/main/assets/logo_256.png" width="20" alt="" /> [Dblore](https://dblore.coprimal.dev) | `brew install --cask coprimal/tap/dblore` | A native macOS database client: notebooks, a SQL editor, schema tools and an AI assistant. | macOS 14+, Apple silicon; links the dblore CLI |
| <img src="https://raw.githubusercontent.com/Coprimal/dotlore/main/assets/logo_256.png" width="20" alt="" /> [Dotlore](https://dotlore.coprimal.dev) | `brew install --cask coprimal/tap/dotlore` | Sync your AI stuff and keep it away from your main codebase. | macOS 13+ |
| <img src="https://raw.githubusercontent.com/Coprimal/EchoDiar/main/assets/logo_square_512.png" width="20" alt="" /> [EchoDiar](https://echodiar.coprimal.dev) | `brew install --cask coprimal/tap/echodiar` | Record any meeting on your Mac, see who said what, and ask AI about it. | macOS 15+, Apple silicon |
| <img src="https://raw.githubusercontent.com/Coprimal/FastMoji/main/assets/only_object.png" width="20" alt="" /> [FastMoji](https://github.com/Coprimal/FastMoji) | `brew install --cask coprimal/tap/fastmoji` | A simple, fast way to insert emoji anywhere. | macOS 14+ |
| <img src="https://raw.githubusercontent.com/Coprimal/memlore/main/public/logo-with-container/logo-iOS-Default-256x256@2x.png" width="20" alt="" /> [Memlore](https://memlore.app) | `brew install --cask coprimal/tap/memlore` | A privacy-first, local-first journal with rich, optional AI. | macOS 13+ |
| <img src="https://raw.githubusercontent.com/Coprimal/OpenDisplay/main/assets/logo.png" width="20" alt="" /> [OpenDisplay](https://github.com/Coprimal/OpenDisplay) | `brew install --cask coprimal/tap/coprimal-opendisplay` | Unlock Flexible HiDPI scaling and manage your screens. | macOS 26+, Apple silicon |
| <img src="https://raw.githubusercontent.com/Coprimal/PopGuy/main/assets/logo_nobg.png" width="20" alt="" /> [PopGuy](https://popguy.coprimal.dev) | `brew install --cask coprimal/tap/popguy` | Select text in any app, get a floating toolbar to improve, translate or transform it with AI. | macOS 13+ |
| <img src="https://raw.githubusercontent.com/Coprimal/SegDown/main/assets/logo_512.png" width="20" alt="" /> [SegDown](https://github.com/Coprimal/SegDown) | `brew install --cask coprimal/tap/segdown` | A video download manager for your browser: save the whole video, or only the time ranges you mark. | macOS 15+, installs yt-dlp, ffmpeg and deno |
| <img src="https://raw.githubusercontent.com/Coprimal/SimpleMapper/main/assets/logo.png" width="20" alt="" /> [SimpleMapper](https://github.com/Coprimal/SimpleMapper) | `brew install --cask coprimal/tap/simplemapper` | A lightweight key remapper for macOS. | macOS 14+ |

OpenDisplay's token is `coprimal-opendisplay` because the official Homebrew casks already have an
unrelated `opendisplay` (another app, also named `OpenDisplay.app`); the two conflict, so install one.

## Updates

The apps update themselves (Sparkle), so their casks are marked `auto_updates`. A plain
`brew upgrade` leaves them alone; `brew upgrade --greedy` updates them through Homebrew too.

## Uninstall

```sh
brew uninstall --cask <app>          # removes the app
brew uninstall --cask --zap <app>    # also removes its settings and caches
```

## How the casks are made

Each cask is generated and committed by its app's release script (for Histq,
[`scripts/publish-cask.sh`](https://github.com/Coprimal/Histq/blob/main/scripts/publish-cask.sh)),
with the version and sha256 of the notarized zip on the app's GitHub Release. Don't edit
`Casks/` by hand: the next release overwrites it. Report problems in the app's own repository.
