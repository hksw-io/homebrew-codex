cask "codex" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "apple-darwin", linux: "unknown-linux-musl"

  version "0.181.0-alpha.31"
  sha256 arm:          "4c5a134fa2523a8aa2bf6201ca7c154e881493b66689ec7e387392199a831b68",
         intel:        "96a62e3095edced125846c6716d21168adcf8307750faa8a7ad494c5fee1f1d3",
         arm64_linux:  "0cb3756ea826680476d68e79c61b59d04aa6e2a342c6395a60775a110cdba893",
         x86_64_linux: "bcbd2566a83de87d47e6c2ab9b633b9203d3e730ca9f28edecb33133b758faff"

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
