cask "codex" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "apple-darwin", linux: "unknown-linux-musl"

  version "0.181.0-alpha.26"
  sha256 arm:          "bfa7c07e6807916ea4095721306bd60ce5bbc553da376de8a8de0d9693c301c6",
         intel:        "15ab53c0e0ea70a4b00eb5edef4797d476e9e4061e4a2c09a94ccf69552b7472",
         arm64_linux:  "eda8af83ce28a0fbd60b0520b7a774f0e5201f1f0d9eba5f8541ea0a27154739",
         x86_64_linux: "ea952b042b0b414c8f3efe81d5091f08171d0103e056dd6c55044d70626902f0"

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
