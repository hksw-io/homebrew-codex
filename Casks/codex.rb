cask "codex" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "apple-darwin", linux: "unknown-linux-musl"

  version "0.181.0-alpha.34"
  sha256 arm:          "0a7675b0d68bc715bf1eda86c835877ddbf1c86edef48f51255733eb0e820838",
         intel:        "71d2cd6d3950c3c74ff75c255795a70f45f60b52bc4642542a8bc71758a5b156",
         arm64_linux:  "676aa5d6d74dca26048aeb2948c40b86ff29ce0db4c32b980571014ef1cc10dd",
         x86_64_linux: "c2d0b35dd4e844cba048d3603e7fde2cbe6c6e9e277c8ca901179c189a9a655e"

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
