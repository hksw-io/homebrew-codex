cask "codex" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "apple-darwin", linux: "unknown-linux-musl"

  version "0.180.0-alpha.29"
  sha256 arm:          "128b61b70e423b555607efcc9b7c9ef8d7c859adf13824989341e60b1f1d33e9",
         intel:        "0d780412d14a6656fed90ca267d802b82c32aaff2d04253cdc5bad594232174e",
         arm64_linux:  "3304b46bf1e30bcd8cf6b20663181a929203d4ea1569be0c5c6d0c3f84dd2ac2",
         x86_64_linux: "5b9f6c81f87ca17457380c7071ceb4af93a5c550200c267e45f3b95bcd29c2ef"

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
