cask "codex" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "apple-darwin", linux: "unknown-linux-musl"

  version "0.175.0-alpha.7"
  sha256 arm:          "f3cbf1597b07cd2e8b9bc9d182c63060fdaeb05894d513bc4febe7513bd6147f",
         intel:        "3d8fa1213756d5ab41432e732699a5259065269f40a9879afc333a7817f91e2c",
         arm64_linux:  "6b38745687c0ac0c81a12572cd98246bcba9fbb064f14f955f50b2f765d3ffd2",
         x86_64_linux: "25f821f6315a93f0adb7d5e7581bb04bb6f048b8ee48e79b54d31defc2e33b72"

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
