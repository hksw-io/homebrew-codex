cask "codex" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "apple-darwin", linux: "unknown-linux-musl"

  version "0.174.0-alpha.16"
  sha256 arm:          "01d51f70dc778eb9e06c2dc2ffe7f959c4978e01d68dece6d4507de167076136",
         intel:        "4873e74212f7391c8599068909be48dca90a2ad68438146c73164f1500214658",
         arm64_linux:  "89d8b8cb905724e7020392e23cef154ab7d3b47426017147374f8dd7771e22de",
         x86_64_linux: "afbe5ed1758f82fa827865dd1243bfe8169da266281ca4157bec1c7e0bf6a5c0"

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
