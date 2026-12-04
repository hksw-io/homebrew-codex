cask "codex" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "apple-darwin", linux: "unknown-linux-musl"

  version "0.176.0-alpha.6"
  sha256 arm:          "19224a598df43056538e11a650b448874d7ffbf41cdc529ea7323ed9786073ec",
         intel:        "e4ff73b2063f952c2be3df8dd802208eb4ffb4646106f406662edb6f7d3beada",
         arm64_linux:  "5aecf60c4d39706c12e8e37d36151a9f296faa1c90acf90e8f5c777a98383b66",
         x86_64_linux: "13f6d88632e9e0f2afbf806a270ffbf7cf1c959bee55320ca3bdfc9e9dd973c6"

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
