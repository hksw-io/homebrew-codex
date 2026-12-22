cask "codex" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "apple-darwin", linux: "unknown-linux-musl"

  version "0.180.0-alpha.25"
  sha256 arm:          "4f58e02e105f3b06d15bc44061f6b4f63bcbbe138d96451903fe4ff8ea9140b5",
         intel:        "438461b8966c4a0d705727e56baf99b052b9811f23609f4c081e47571a45221d",
         arm64_linux:  "d8766f4a91632389e1f449ba5d5541dcf947ccab54473ebc5c597201138aa4e1",
         x86_64_linux: "5aabf42ec4aef9caffbf40ecffb20bffda6d7ae8eaf94db3acda951e26d178ec"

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
