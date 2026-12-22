cask "codex" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "apple-darwin", linux: "unknown-linux-musl"

  version "0.180.0-alpha.27"
  sha256 arm:          "48cb282cbb00ce4816bcfd31f0b6d2dfa67cca6b7be06b091a3072c929c78db8",
         intel:        "61195e6df5a6625be5efc4dfefc207e5b96bd009e74675db09ca2bace792a5c4",
         arm64_linux:  "5bac195baa890c9e83754e3b2ab3a82475f1d3150ba605dca8c41c086e8bb1be",
         x86_64_linux: "c4183f53d531264c4439a915f2e9c3e933224fcf521bc036383817d41ccfdfb2"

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
