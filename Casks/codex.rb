cask "codex" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "apple-darwin", linux: "unknown-linux-musl"

  version "0.176.0-alpha.12"
  sha256 arm:          "c58c989e4b3a3591b638e5b31d4df90f0638ab16c402dd3fd4e3062fa6e4d3d0",
         intel:        "148bdd9bebe88564c054cdf9532fed4da7bfc0a51b45eaa8adca0cccdc8ff886",
         arm64_linux:  "3618e2922dd684dcde57e0e1adc68aaf591a989d88a235afdc35ae89f902a5d0",
         x86_64_linux: "9e6f6b2a674d10cfe72b203307422a0e86cacdd221f414a01d5aa6dab05a5e68"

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
