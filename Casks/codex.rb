cask "codex" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "apple-darwin", linux: "unknown-linux-musl"

  version "0.174.0-alpha.12"
  sha256 arm:          "29a05e143b97124ac2c11b20653f16bb3ba516bca8e3db4ecb73f1e4fead165f",
         intel:        "33f99ec66d1b31721c6a6adf41f55f5ed9acdca9be647e7fc88b4ae4b8a3e817",
         arm64_linux:  "d06acc4d699d0b2b816bcaa8a8e2debfd6ccb3fb698231e9109badd9a4926a01",
         x86_64_linux: "3537c1f96b3a5d3f93a3a54242de1805022fb9ddc6a2f880726cf843e7db8c4b"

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
