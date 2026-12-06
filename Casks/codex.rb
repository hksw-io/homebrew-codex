cask "codex" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "apple-darwin", linux: "unknown-linux-musl"

  version "0.176.0-alpha.23"
  sha256 arm:          "c707e534494d9b2f5647e83437f7c258edf7cbf854361a36dc405a8bdff57c67",
         intel:        "55febf187b43a5161dfb52bc9191ab5ab4526c5588cec8eb2371ed5752e0ad10",
         arm64_linux:  "f125a37406ff3e33ba3a9efd9d4b5e962fcbc1c7169e800a09b09f9dd82cb776",
         x86_64_linux: "1618730f280bec7d94575c80288af256a72a143190b11e70c04770cf7ba995ea"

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
