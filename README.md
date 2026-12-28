# homebrew-tap

Homebrew formulae maintained by [@O6lvl4](https://github.com/O6lvl4).

## Install

```bash
brew tap O6lvl4/tap
brew install gv
```

Or in one step:

```bash
brew install O6lvl4/tap/gv
```

## Formulae

| Formula | Description | Source |
|--------|-------------|--------|
| [gv](Formula/gv.rb) | Go version & toolchain manager. uv-grade speed. | [O6lvl4/gv](https://github.com/O6lvl4/gv) |
| [codopsy](Formula/codopsy.rb) | AST-level code quality analyzer for 34 languages. | [O6lvl4/codopsy](https://github.com/O6lvl4/codopsy) |
| [wyvec](Formula/wyvec.rb) | Compiler for Wyve, a small language whose performance contracts are proven. | [O6lvl4/wyve](https://github.com/O6lvl4/wyve) |

## Updating formulae

When a new release is cut on the upstream `O6lvl4/gv` repo, the `release-tap`
workflow there automatically opens a commit against this repo bumping the
formula version and SHAs. No manual editing required.

## License

Each formula tracks the license of its upstream project. The tap repository
itself is under MIT.
