# Written by poneglyph's release stage (.buildkite/steps/release-glyph.sh) on each vX.Y.Z tag of
# poneglyph-si/poneglyph; never edited by hand. The tarball holds the one binary.
class Glyph < Formula
  desc "poneglyph CLI and Claude Code hook: write and read what your agents know about you"
  homepage "https://poneglyph.si"
  version "0.2.2"

  on_macos do
    on_arm do
      url "https://github.com/poneglyph-si/homebrew-tap/releases/download/v0.2.2/glyph-v0.2.2-aarch64-apple-darwin.tar.gz"
      sha256 "d7ecaed17e3e664894eafaeee0501e71d11707a2342b192e763b6a0b681d4ece"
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
