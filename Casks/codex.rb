cask "codex" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "apple-darwin", linux: "unknown-linux-musl"

  version "0.175.0-alpha.10"
  sha256 arm:          "28da210e6dff2eb0383358cb03ec32d4124804dab167d5a2684fb8fd28a055c4",
         intel:        "f25d8651264489f6fa5d2fedaa374875f036084298ec6dcc0648cce79c0827c5",
         arm64_linux:  "109d978be0fc7525950ddaee49930ba41f84e3812b21e1674672f895b919aab5",
         x86_64_linux: "7931ee2a14aa528a03efcfd0a79c3cea9620868b1d0d356f335258b81f6a5f26"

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
