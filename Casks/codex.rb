cask "codex" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "apple-darwin", linux: "unknown-linux-musl"

  version "0.175.0-alpha.15"
  sha256 arm:          "7e913af65aafe65aa6fee041f00690542c5e6c8d2b9a1b6859a48247d5167d9f",
         intel:        "6d61c86705152c421cec263f7b957effd1bcd0d636f6d993579d447e3d8b2c60",
         arm64_linux:  "9b05d017b327ab83437dbe09b08e41aa69ed7605f0cfb965ab6d6696816d0218",
         x86_64_linux: "d64bb575f64c83b6fe4649c3df00a53f4d7642d3a578478874b52d6591da36bf"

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
