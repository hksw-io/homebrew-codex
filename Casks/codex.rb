cask "codex" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "apple-darwin", linux: "unknown-linux-musl"

  version "0.176.0-alpha.18"
  sha256 arm:          "4ee91fb964845f396cc760bd39fdd10f1c5aee41b8315e1332b80cea6e650fb7",
         intel:        "6234cfce71acff6f787a65655250c6445bc854116f72dafdf8b0b58c748016a5",
         arm64_linux:  "bbaab2364e5f304d4c90fa7d8677e971bc8087faaeeb575171b011736640f897",
         x86_64_linux: "da57e6fe704fd677e2ca08427763b86ff8a34f29b34d8a3f7d5542f2a35fcf01"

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
