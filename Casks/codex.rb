cask "codex" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "apple-darwin", linux: "unknown-linux-musl"

  version "0.178.0-alpha.1"
  sha256 arm:          "1f45a194abce650cb6524dcb950141dd8bd5b91dd4011cfd491bea393b11ca20",
         intel:        "4332c9da803ccb33344ff90e1b3221336150bfc2547f7f561745eb0513506012",
         arm64_linux:  "ad92d9a912f5cdae65ec67629b4c908e11e408756da50eb86515a321d6f76b69",
         x86_64_linux: "9c04a1326d41572a46de6956a216013ccff913dbbd601ab64c1330c0f747fbc5"

  url "https://github.com/openai/codex/releases/download/rust-v#{version}/codex-package-#{arch}-#{os}.tar.gz"
  name "Codex"
  desc "OpenAI's coding agent that runs in your terminal"
  homepage "https://github.com/openai/codex"

  livecheck do
    url :url
    regex(/^rust-v?(\d+(?:\.\d+)+(?:-[0-9a-z-]+(?:\.[0-9a-z-]+)*)?(?:\+[0-9a-z-]+(?:\.[0-9a-z-]+)*)?)$/i)
    strategy :github_releases
  end

  binary "bin/codex"
  generate_completions_from_executable "bin/codex", "completion"

  zap rmdir: "~/.codex"
end
