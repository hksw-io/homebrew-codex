cask "codex" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "apple-darwin", linux: "unknown-linux-musl"

  version "0.176.0-alpha.27"
  sha256 arm:          "ae8bea5adbfab4dfd96935974eb215df6d09ef42321d3f1443b2a2e35d348fa4",
         intel:        "c57020d0d0a0ab9915659f8e13b8c3b3ecd14a1be3a981cd5b9c8d91415dc5e7",
         arm64_linux:  "5755d810a0bc43c6da69404c776f50fcc17fbcd2884b0bd4d54834c4b14f5522",
         x86_64_linux: "ce67d324229e190ce3ac8d25f98e08db0f694f120f2ac1df243b27b9bab98bf1"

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
