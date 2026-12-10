cask "codex" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "apple-darwin", linux: "unknown-linux-musl"

  version "0.177.0-alpha.7"
  sha256 arm:          "e95eba30b3e9bbaf1b798ef82d9c05d0e19fb0c997f1a59fb2e188439d2fd500",
         intel:        "230fba10d2956d26bcf6948aceaa1a2a7c48298ec8759b85953598afc3147a79",
         arm64_linux:  "d1b6aa4c42fb10e190309f3b8818133e2189f8f046f86641a2aac2a34bfc5828",
         x86_64_linux: "ddb9ddecf14f0c8c6dd1213df9a37f07053da41393ca6d24a82594e940acf03c"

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
