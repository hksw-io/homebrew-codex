cask "codex" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "apple-darwin", linux: "unknown-linux-musl"

  version "0.176.0-alpha.7"
  sha256 arm:          "84cf8150f5b67c7e2f592a9e83aef4878a23ecad4470fb50760a51be4a3b16f0",
         intel:        "7a3b74f21e35607be4132310e8d18b0987198af7647214cce7cfe6aefbc6b35b",
         arm64_linux:  "3e1a90974f9d7a68e33e381e4aff0f647fb217029bd27f3040f6a0b59dd59165",
         x86_64_linux: "edad71259b8d72acb0f239215ef7088d2d09188b8b509261be12ab09ed87f512"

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
