cask "codex" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "apple-darwin", linux: "unknown-linux-musl"

  version "0.180.0-alpha.21"
  sha256 arm:          "e471abb9dd1d95587952bd4afd71f17048ec203b03bc09be82f4b29fa69fc0ed",
         intel:        "0773077bd4ebc6625d101cf90f0f08c5cabbabe4bad374c6ef02c69b99650cf9",
         arm64_linux:  "e2979743636fc1c3f10f773fbf2ab98c054f9583b5bcfb3318522ebc74b79149",
         x86_64_linux: "618b48d934243ed4213b71e3f507efc1bf740d00dcdbea320366829f80bd987e"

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
