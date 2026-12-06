cask "codex" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "apple-darwin", linux: "unknown-linux-musl"

  version "0.176.0-alpha.24"
  sha256 arm:          "1a586eb42a7e4c35231ac0e61ad9133cec5fe720ee3c486258ca1252062e28d5",
         intel:        "2bbe65785b106d87d3db9d252c000b1ddcfea42f48118809fc081088e3f1fb1b",
         arm64_linux:  "73722f2fb1b31016fbf311c34aa1cd725225d316511302939f8da21bcb201d47",
         x86_64_linux: "d8fd1e70b8fe240026df6a2791a2844a65c6ddddb5f66823212a9354a245290c"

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
