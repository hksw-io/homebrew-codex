cask "codex" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "apple-darwin", linux: "unknown-linux-musl"

  version "0.175.0-alpha.19"
  sha256 arm:          "8827fc382ed4266a0857a1e3c3c5b046e4c4e9b5a7d60cb0841f7b5c2ca3b561",
         intel:        "0f9ee70f9eb5ec617310c4b1c563ed87211936a04a386babf058430e6d78f305",
         arm64_linux:  "1ff2b63ea17cb7d4e2611cd9293e4a592ca62936fc50813cdf8b8b82da7fec22",
         x86_64_linux: "90e76a933a1760cb26830352f53558de700818b65a72342a450511af34e5269e"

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
