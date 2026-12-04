cask "codex" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "apple-darwin", linux: "unknown-linux-musl"

  version "0.176.0-alpha.1"
  sha256 arm:          "86f8b88484b21b6fd007792106d0f93df42aaf905f1d2c1e6f2561a11ae3eadd",
         intel:        "9bd9b0a1be670ef8fb8432a9d8e08f1d8e4b1e4f4581988eda0f055f7dd29ad2",
         arm64_linux:  "00c311ea01c6ee1409e45a456d95fb7f21c6d44eceee15ea6fbbb4b996a43096",
         x86_64_linux: "0f7cb31764944d7627a2101e597f0ef357eb5486f4873d512e46338b36948991"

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
