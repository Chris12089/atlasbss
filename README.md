<div align="center">
  <h1>
    <a href="https://gumtune.net"><img src=".github/assets/windy.png" alt="Atlas BSS" width="64" valign="middle" /></a> Atlas BSS
  </h1>

  <p>
    <a href="https://github.com/amer6767/atlasbss-live"><img src="https://img.shields.io/github/stars/amer6767/atlasbss-live?style=flat&amp;label=%E2%98%85&amp;color=08C" alt="GitHub stars" /></a>
     <a href="https://github.com/amer6767/atlasbss-live/releases"><img src="https://img.shields.io/github/downloads/amer6767/atlasbss-live/total" alt="GitHub total downloads" /></a>
    <a href="https://github.com/amer6767/atlasbss-live/blob/main/LICENSE"> <img src="https://img.shields.io/badge/license-AGPL--3.0--only-blue.svg" alt="License: AGPL-3.0-only" /></a>
    <a href="https://discord.gg/KevBAZ3SE9"><img src="https://img.shields.io/badge/Discord-5865F2?logo=discord&logoColor=white" alt="Join the Discord" /></a>
  </p>

```lua
loadstring(game:HttpGet("https://github.com/amer6767/atlasbss-live/releases/latest/download/script.lua"))()
```

  <p>Based on <a href="https://github.com/Chris12089/atlasbss">Chris12089/atlasbss</a>. Live releases are published automatically from <code>main</code> after CI passes.</p>
</div>

## Screenshots

<table>
  <tr>
    <td width="50%">
      <p align="center"><strong>Autofarm</strong></p>
      <img src=".github/assets/thumbnail.png" alt="Autofarm" />
    </td>
    <td width="50%">
      <p align="center"><strong>Natro Macro Graphs</strong></p>
      <img src=".github/assets/graph.png" alt="Natro Macro Graphs" />
    </td>
  </tr>
</table>

<details>
  <summary><strong>More Screenshots</strong></summary>
  <br>
  <table>
    <tr>
      <td width="50%" valign="top">
        <p align="center"><strong>Auto RBC</strong></p>
        <img src=".github/assets/auto_rbc.png" alt="Auto RBC" />
      </td>
      <td width="50%" valign="top">
        <p align="center"><strong>Remote Control</strong></p>
        <img src=".github/assets/dashboard.png" alt="Remote Control" />
      </td>
    </tr>
  </table>
</details>

## Live testing

The loader above always downloads the latest published production build. Each `main` build runs the index, formatting, tests and source analysis before publishing `script.lua`, `dev.lua` and `SHA256SUMS.txt`. Gameplay still needs to be tested in Roblox; see [FEATURE_STATUS.md](FEATURE_STATUS.md) for implemented and unfinished features.

## Contributing

Fully AI-generated PRs are allowed. See the [contribution guidelines](CONTRIBUTING.md) for how I give credit.

## License

Atlas is free and open source under the [AGPL-3.0-only License](LICENSE).