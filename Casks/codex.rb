cask "codex" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "apple-darwin", linux: "unknown-linux-musl"

  version "0.176.0-alpha.34"
  sha256 arm:          "4f2da373a55f04dd2764ab571d21b909cad598933db82f36e2f9ba85dc9059d5",
         intel:        "7963397184eecc56470763bfc722278422b896f11280da475ba95a0f676e5678",
         arm64_linux:  "223142639874de7b745b540a79ea77ae10cdf2e2294efef1f4e813716d4176bd",
         x86_64_linux: "af796d030838d158ddec7966b9e16c18462a7f4292909727e8f02558d4abc717"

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
