cask "codex" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "apple-darwin", linux: "unknown-linux-musl"

  version "0.181.0-alpha.3"
  sha256 arm:          "a0eba40dc9ca44d44168a8cc6e934ba7ebec5b2b07312e32be5f5106c111ebd1",
         intel:        "aeec8cb6299637669bb7d3af61aaa309aaa00830852231fd35ebcf266dd361a1",
         arm64_linux:  "f06cdbff7ff83add2c309174711988422d67894d96b705e782f1dc868d663d6d",
         x86_64_linux: "8e8186d3e308e403f0895ddbbe07bfbade4275216f1625b5558fbd71f9fd5281"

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
