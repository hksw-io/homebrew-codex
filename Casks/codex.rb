cask "codex" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "apple-darwin", linux: "unknown-linux-musl"

  version "0.181.0-alpha.1"
  sha256 arm:          "3ea924cf0b606cfc90eadb3af3be826590b483994bf8e8b6e2303851a8de66d9",
         intel:        "d68b776dcbab2f7d68c92edc2c4cb05fb7913d72d1aef6c9352fc73fe0745e70",
         arm64_linux:  "7b33c3b96d27ccc4e4eb96c7f31623bdc6532be5b8d5c1cac586fd78bbc39c7f",
         x86_64_linux: "f21889d9c12447964bdd86a2af86e62586f3bd1628c7ad206179b03b637dae22"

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
