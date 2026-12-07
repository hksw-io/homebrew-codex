cask "codex" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "apple-darwin", linux: "unknown-linux-musl"

  version "0.176.0-alpha.35"
  sha256 arm:          "d45f0b27b6d92f0d371a38a570979f347b469c787861dc2c195b150828ac09f1",
         intel:        "c11a06a3e02c052508ddfd42bf688fa3827b0e703906e4d433d7ac20884eee4e",
         arm64_linux:  "88687ba9025d60f60361f70f9e45746093e1b3754a820f22a1a0ae435335b29b",
         x86_64_linux: "02e4da6979a386d455e3ce66df76294292a7c84b7d0e63a8b08aa3b45f47a474"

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
