cask "codex" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "apple-darwin", linux: "unknown-linux-musl"

  version "0.176.0-alpha.29"
  sha256 arm:          "aa23d1af13b16c40997fc5c068fb228b1e5cc9d8a0699f40186dfc4186809fd0",
         intel:        "f4c7b66ac09affc2827b207a543a038668429be39f714c58e77b60a2f559c34b",
         arm64_linux:  "9dd04bc8839207f9b3374d901a406c016626956e22c64a96839db61f72b1d1d7",
         x86_64_linux: "8e552268e695f5ce157134c01266fadfb2701650fed7fac5e84aad4c30fd6e8e"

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
