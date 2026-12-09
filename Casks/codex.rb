cask "codex" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "apple-darwin", linux: "unknown-linux-musl"

  version "0.177.0-alpha.3"
  sha256 arm:          "0ed2adc5635aa2527d280139887b4a9b7568a083cad5e7ac39a693ff772c22fd",
         intel:        "fb758c218ddc782e6da44e4bac409a9f0d9d96256c70816627afc2dcd76fb9e2",
         arm64_linux:  "86274d47abbac9bd07d1868cbdd56859b8f164b01a10ab0246cc4bb2a5bf3af4",
         x86_64_linux: "5304c2d40332fe7bea0d7fc00bd1ef06e9bca5434c68d0d1fef636f7a7940ecf"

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
