cask "codex" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "apple-darwin", linux: "unknown-linux-musl"

  version "0.179.0-alpha.4"
  sha256 arm:          "b60c465082159e8c6d3fb138e58d35c7825167212926117e5304ec9bc1d51ed6",
         intel:        "33181d697c96271289172ff1ed75c220eed6cd4706bb99569a63f06ed0a3aa3b",
         arm64_linux:  "42c5c157ac53f58dbb8491519d6b662a04c6d22e607c6e1a0c1ed73b17e28e5f",
         x86_64_linux: "ea97f218609e7ca184d689806468ac2a7286f712f9917a5452d9a2b4ca253be0"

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
