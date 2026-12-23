# poneglyph-si/homebrew-tap

The Homebrew tap for `glyph`, the poneglyph CLI and Claude Code hook.

```sh
brew install poneglyph-si/tap/glyph
glyph setup        # once per machine: snapshot, hook entries, sign-in
brew upgrade glyph # updates
```

`Formula/glyph.rb` and the release tarballs under Releases are written by the
poneglyph repository's Buildkite release stage on each `vX.Y.Z` tag; nothing
here is edited by hand. The source repository is private; the binary is
published here so a machine needs no credential to install it.
