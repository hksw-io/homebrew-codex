cask "codex" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "apple-darwin", linux: "unknown-linux-musl"

  version "0.178.0-alpha.7"
  sha256 arm:          "56980aad7d6658298e2c419c3acd84fce7f75c143eeb1ccfc211da879fbf9e1b",
         intel:        "1d5a9c735693d7553e2c80bb2a80dcd053dcc430c2f2e676e813bdf6c854af8f",
         arm64_linux:  "d8aa1744f593c9096e5188015d1a50a09277882b580d6f480ab5461585db1e6e",
         x86_64_linux: "da7e758c79d2c32ea4ff79ba567da532b9f679fa9ba11e8aedbd2a8c9ee0abc0"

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
