cask "codex" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "apple-darwin", linux: "unknown-linux-musl"

  version "0.176.0-alpha.45"
  sha256 arm:          "e3537128d30ec762c9c7028bceb2434d75433d0d2d50535db30c5b50d78aa616",
         intel:        "e82161781f812786fa6e755f9f836835cf85da6fa7209ddddd7131c665d629ff",
         arm64_linux:  "7d408a7fef4ec74a1e3fcc795860069e8f325d41f3a202572ddf6e68ac3209fd",
         x86_64_linux: "a6fc2490d441b38779a3a69ba5cb8bb84ea5b5616023d2a2c541e5b076f8fd3c"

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
