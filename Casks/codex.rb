cask "codex" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "apple-darwin", linux: "unknown-linux-musl"

  version "0.175.0-alpha.9"
  sha256 arm:          "7b6f0e2c7baaef46fdd27afa3e63d04194bd799b9e674057269592cd217b5a49",
         intel:        "b364cd3aca9ff587df60ac3260a3603a03940f384bdf6111eb99f49809bfed6f",
         arm64_linux:  "b7d513d67daefd87319dce569f943a313cb6ad4e877c816a54271dc2dd419ed8",
         x86_64_linux: "7d97e2423f5d5889159986f64b5b08e6d6d5d85672e9ff6978a623d18d6ae330"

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
