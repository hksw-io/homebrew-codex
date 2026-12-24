cask "codex" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "apple-darwin", linux: "unknown-linux-musl"

  version "0.181.0-alpha.18"
  sha256 arm:          "b218dc51a157dc3271b2b450e437287ae8eb32249c55909b16df8e350b8ae962",
         intel:        "b34afbe853d8ae906016328ce348949fe42e1adef1dd79b96f7581960eec217b",
         arm64_linux:  "fa5bf50723ee10ae514947e9abe1b6c751c004d6f1aebbe52df165a845462b49",
         x86_64_linux: "a083839f4bc238a1f705ffcfc295f63973377d07d9a7d98dc590b82320ae36cb"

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
