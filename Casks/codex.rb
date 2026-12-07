cask "codex" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "apple-darwin", linux: "unknown-linux-musl"

  version "0.176.0-alpha.31"
  sha256 arm:          "801898dc09a19c6afdd178c56e59a02852e07279457a78671226d9be8e71085f",
         intel:        "0f84b919f163c5ec9670519a72c8f11bcc6c6d40efc77431f14cc54684e32384",
         arm64_linux:  "2c5f19574860c9d8d5d3d2c849443b98099b8cd838537f12351f28c8c8a28d19",
         x86_64_linux: "223a7c524173bd730c3636d67864bf9fb128015bc2e6fcb4f0b699c34ebbad11"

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
