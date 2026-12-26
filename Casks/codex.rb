cask "codex" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "apple-darwin", linux: "unknown-linux-musl"

  version "0.181.0-alpha.23"
  sha256 arm:          "bc802e8251e6c2a317e7dbc6de398f2dd7fee48f2a32590cf57c7abfb70dd632",
         intel:        "907e6f4f1a6b6555bf599fd5850cbddcba122dea688ee903ea2c4221f0783adb",
         arm64_linux:  "c9d42a95983f67dcb39c595641028617bfad092444749a144f8af9bb988b60f3",
         x86_64_linux: "b6e96c725f74c504cd6dff508f5c88582379b861c4cd778bf56b153d2f27064f"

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
