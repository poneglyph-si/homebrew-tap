# Written by poneglyph's release stage (.buildkite/steps/release-glyph.sh) on each vX.Y.Z tag of
# poneglyph-si/poneglyph; never edited by hand. The tarball holds the one binary.
class Glyph < Formula
  desc "poneglyph CLI and Claude Code hook: write and read what your agents know about you"
  homepage "https://poneglyph.si"
  version "0.2.10"

  on_macos do
    on_arm do
      url "https://github.com/poneglyph-si/homebrew-tap/releases/download/v0.2.10/glyph-v0.2.10-aarch64-apple-darwin.tar.gz"
      sha256 "311c54171aca3297570376849cd18a69c9e567a75e935c131ddc9c041d15531d"
    end
  end

  def install
    bin.install "glyph"
  end

  def caveats
    <<~EOS
      Set this machine up once (a snapshot of its memory files, the Claude Code hook entries, sign-in):
        glyph setup
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/glyph --version")
  end
end
