cask "codex" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "apple-darwin", linux: "unknown-linux-musl"

  version "0.176.0-alpha.26"
  sha256 arm:          "6c7948bb9e31d817840e66ec72bfdd60e2311a20a52731d5d10aacbd2f90323d",
         intel:        "2d6030e6e90264ed0f665d81906498d145cb97606b3da0c89968cf01012d2d66",
         arm64_linux:  "817cf30ed2fc800029233e3db99cb78042f96ce14688d17e5aaaedeaefb69f84",
         x86_64_linux: "b5f071603ea6a63655de0317b731db02e24a376332388ecfc2cb4544729aa310"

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
