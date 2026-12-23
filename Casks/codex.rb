cask "codex" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "apple-darwin", linux: "unknown-linux-musl"

  version "0.181.0-alpha.12"
  sha256 arm:          "62d9a37a1be99eba52de30b48c401a6b90741ad3ee25a9aeafacdab4fa786975",
         intel:        "b2590394739ed030b8cc8d3be8f5cfe9b02620f253f7eddb48dd9aec6be7bf15",
         arm64_linux:  "d4b7ef7cc1f336298bdb55a040ae7c91a0e867f5b434bb8cc2816d7f578de375",
         x86_64_linux: "7fee79a3744818b032af91f1eb743e1e806bf685be17378fdd655e89e7b5d9c3"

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
