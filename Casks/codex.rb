cask "codex" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "apple-darwin", linux: "unknown-linux-musl"

  version "0.176.0-alpha.33"
  sha256 arm:          "afad9914e6fbba200a2ec3b2edde5548be3990ede922b61a13506a38e2d6532c",
         intel:        "9c2fa1798336189a889346c2dddadc5952e90a9fac13ae7cf5e5f9a1ba62392b",
         arm64_linux:  "ed89f2306000a840689779290c6e1fece31f173afb037fbc6af1e60681ca0485",
         x86_64_linux: "0014379d4ca1ca87f73cebc2f5372e3c414d6b0f9bdc3b271107a55f0c07434e"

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
