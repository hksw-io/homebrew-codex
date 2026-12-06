cask "codex" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "apple-darwin", linux: "unknown-linux-musl"

  version "0.176.0-alpha.25"
  sha256 arm:          "ef620a7b0717ce40535a4d4c0852c19866e642541f69d3dd563b4a47ef54fff4",
         intel:        "ab76e8401903393cde47da8f0f2a209996648c9bf61214f3a74913b804ee30e3",
         arm64_linux:  "56c10059f4a912407d47b90737a5f1aad2c1f92d3f676616ff6370400c51035c",
         x86_64_linux: "70ea03f0a792f9fa77561094baf6401230cd138963eccf3090146e6d3a058e58"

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
