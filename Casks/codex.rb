cask "codex" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "apple-darwin", linux: "unknown-linux-musl"

  version "0.175.0-alpha.21"
  sha256 arm:          "29ea261a8eb4c289fac68732c6d1bd37cc01d7f6ff3abaf5f9cdcc9512332bdd",
         intel:        "80f503f12be198867e7796beba3b7334ac2a2b4a45b2a604414266b34e39a7a3",
         arm64_linux:  "714f3d62e4489fc1bf207855a98d9cfcdd0ed070db8919c0fd020686d5242b0f",
         x86_64_linux: "a11ee28880aec90a19c92a67b34f78f3b856df1a3a4f22f84f2391d1f72a12c9"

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
