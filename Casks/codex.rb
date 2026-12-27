cask "codex" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "apple-darwin", linux: "unknown-linux-musl"

  version "0.181.0-alpha.32"
  sha256 arm:          "b6dc9bf77ae58f4bd2f38b88333c9a5138aea21e3828e26eb79e3febc54f21ff",
         intel:        "8495ce1dd806871bfeae0490da4018ee9a62b294d01900a8c5592392a2fc7434",
         arm64_linux:  "11d1a30dba1f636bab388527c7ec380e7b6bb484b0e21622b176601d9b9938f1",
         x86_64_linux: "bd5f6d286e01fa1929a675ebe7e8b3a301e871ad0483add49a31c2e88e8c7928"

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
