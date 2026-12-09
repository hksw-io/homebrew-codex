cask "codex" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "apple-darwin", linux: "unknown-linux-musl"

  version "0.177.0-alpha.1"
  sha256 arm:          "3a87e7f135f77deab3f59780e8e89b52eaecb686a5d3dbc2b0cbfd9ccf0a5350",
         intel:        "f460d71d4b4613033bdd1ff7c19095a933a364d83d7062fa276328d82aa2fcd7",
         arm64_linux:  "7bbe9373f7f8388d27d24390c965887c97ab8b64c3bef29c6576d2cb2745508c",
         x86_64_linux: "13404799e7bcb5fa5d648057f391fb3ec403cf0d8703953f362ec459283aa3ac"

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
