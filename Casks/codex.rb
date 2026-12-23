cask "codex" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "apple-darwin", linux: "unknown-linux-musl"

  version "0.181.0-alpha.11"
  sha256 arm:          "dd6acb5445c45dd82acdd2061edbb8bcb26b245229042d50e066272e8305d9b9",
         intel:        "5b3db6b2adc532ffe559dca4d2396cb37e391072ffd8dca838f8c0545dbf5774",
         arm64_linux:  "1b9fea60a5907f66dd93de4c8189bcbbc6fc0cfa57d97ccbf0c8e1af8a87d782",
         x86_64_linux: "6b9b51d667a2db7378336a668f594e762c125de1a6595c764c7487c4b3d01052"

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
