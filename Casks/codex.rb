cask "codex" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "apple-darwin", linux: "unknown-linux-musl"

  version "0.181.0-alpha.8"
  sha256 arm:          "67a233818dd58d517dc7073df6115162fe98aad83e89e8ab5179ef9a26814c3c",
         intel:        "96147ab8bffa858c7f388db20a1207144a9dcad738e204df556950f31d917415",
         arm64_linux:  "3006241b3d08891bb77bd958b2fceaff5caa09b3dc6a0b44f0256a22f50cee19",
         x86_64_linux: "885544fc2cf41b1fed713b89878a6402627070d3c4c88895b6d18ca57d2d2d70"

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
