cask "codex" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "apple-darwin", linux: "unknown-linux-musl"

  version "0.175.0-alpha.8"
  sha256 arm:          "113a85331f81e0c3f24de78b804545e1a0603cd7c4737b7b28c5cd8270b05f30",
         intel:        "1ee2a82ce67539b988c9031bd1eb82a4ac2e05bd2fe1c39b92ad82054189a789",
         arm64_linux:  "d988174ad0dfeae94927419823170a7c828c0f8d08bdae8029bda08ef85d5f5c",
         x86_64_linux: "b63c1957083c2ef63203635b77c5f19c4ec78248ed982ba108c8c2423a0d0476"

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
