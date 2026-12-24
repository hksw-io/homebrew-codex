cask "codex" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "apple-darwin", linux: "unknown-linux-musl"

  version "0.181.0-alpha.19"
  sha256 arm:          "b9aea956c5e94461f0bdfa207722800a86fc3822203566ecc687b05b82671af1",
         intel:        "842cfc6a2028a13d6b4ab45aa1b0a98f1d857d693ec05d469d8a69ec431a20b2",
         arm64_linux:  "ecddeec81c94f4719b69de82e221d5399737777951cdd43a12c55e2ea6556d89",
         x86_64_linux: "dc8e5b0c0c4f2b6bc2bf1f8559aaaf32c2c053cbcaccba2e7f32fdc794ff0645"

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
