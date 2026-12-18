cask "codex" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "apple-darwin", linux: "unknown-linux-musl"

  version "0.180.0-alpha.5"
  sha256 arm:          "5007834e77951e235aa627eb6b7221b0d692e74574fcae667a44a2027617a904",
         intel:        "bca639164e4876f91e1629cda136ca0baf48729707bd82aefdb1ebe0a36d6060",
         arm64_linux:  "d1b152da153be8e3cc9032f1fc2f2770f4d4c1a4a2b5c019bc3bb855a5183965",
         x86_64_linux: "9c676aba9b13d521081a98dc1fe1a27ed46f21ce8e6cccf31dc52c3766df4900"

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
