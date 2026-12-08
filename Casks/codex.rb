cask "codex" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "apple-darwin", linux: "unknown-linux-musl"

  version "0.176.0-alpha.41"
  sha256 arm:          "437583146c94501bf87d16c1efbb45424336c087c4cab3ffe0d925c0b37e3fec",
         intel:        "4f1232c17c0d8a03c87377339071b9ffaf4ca5d224851fea859c256547862e6d",
         arm64_linux:  "ec3acdeace4beec84bdef86e38ae0a0fefba75db630a993bf9bafff507024e12",
         x86_64_linux: "d18c091e5b5912447352150bb6b0006b2b11c2b50a1ac567cf43562ce829d936"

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
