cask "codex" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "apple-darwin", linux: "unknown-linux-musl"

  version "0.176.0-alpha.39"
  sha256 arm:          "3c4dbd6e6a7a842103adf4e117b27f78c8601c4cc1b401df1de0cd58c4807979",
         intel:        "7ef1cd0036dd6a49cce5d77a49c4552b6ef644a0201c886ce83c1ccc1d74ac15",
         arm64_linux:  "fbe0f18bd16066152cc5086cd3707ee076426f939ace90cf8bc4886ff66f99e0",
         x86_64_linux: "9d6ecfb69b9f64f31e5a54c54ba59d72c72a39fb494c38139d0e9100ed876099"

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
