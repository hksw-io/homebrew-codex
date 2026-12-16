cask "codex" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "apple-darwin", linux: "unknown-linux-musl"

  version "0.179.0-alpha.5"
  sha256 arm:          "5bfb9b96b0b9493d05c09d28ae84cda325f80138a6d270eb594bcd1f0aa7caa1",
         intel:        "99059c1707166d996dbc663b8b75f31fc3a2e0774fe9840b1d82c7277cf4b713",
         arm64_linux:  "d55982a973152d3937cdf512e5d4fb38e9bbf738df80872bd94e033d7056a01e",
         x86_64_linux: "b352e1ea22ec62bb56c90f056272e53afbdcfb3ed2c2e3293e33cd3ae024405a"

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
