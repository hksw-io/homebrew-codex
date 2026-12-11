cask "codex" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "apple-darwin", linux: "unknown-linux-musl"

  version "0.178.0-alpha.2"
  sha256 arm:          "794c9c7c7c4512e9934ac3c977a2d8ae4a0bcf155ddca61bc92ce3039fee00da",
         intel:        "a6f8c9cc98707d073628a2e9c40f83e65a37eb58a674ee4eb67f387b57f9b7b5",
         arm64_linux:  "7fe3f3446f8cef10410df7303ad81d14187b8c823496f6daee1463b6992532d7",
         x86_64_linux: "c957d9d1bc215545b6278b6bd30dde0cac113ab09989f7a34d3cb5687b6f673a"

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
