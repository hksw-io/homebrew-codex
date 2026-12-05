cask "codex" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "apple-darwin", linux: "unknown-linux-musl"

  version "0.176.0-alpha.14"
  sha256 arm:          "ac6a65e5d409b92e73d065f236fd87b51e242c0d8e5a5861412eb1d55ddef30d",
         intel:        "8329e83d57d6b9954edbb657411b596f356019fb3d9127a6ab762da6572e31e8",
         arm64_linux:  "a086ebd02039791ca4b3e822b7ba53d1f5ede1357f200810b399bb1724aa2950",
         x86_64_linux: "263cfef0ea6d96211dc8e744d3bfa34701d70fa4da03a60be123e1407fd6526c"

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
