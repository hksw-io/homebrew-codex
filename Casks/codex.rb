cask "codex" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "apple-darwin", linux: "unknown-linux-musl"

  version "0.180.0-alpha.28"
  sha256 arm:          "3a584eb6729cffd00ed0ea97061b4dcccd0785e62e1eb0dc4eea3eed3189cd52",
         intel:        "33f70b94f408f0a518c8b0c531d4a6d46ddee63c7ab0f375dc5b93f39670a91d",
         arm64_linux:  "07b0bbb3abf47f4bcd9e1b32f2abac78c94e111472415d50641e522373b41d56",
         x86_64_linux: "ff0edffbf3ac64dd68843c25ab6c7455706c887e312b7fb719b7470e1fe4edfd"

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
