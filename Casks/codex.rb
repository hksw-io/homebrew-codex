cask "codex" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "apple-darwin", linux: "unknown-linux-musl"

  version "0.180.0-alpha.3"
  sha256 arm:          "cffc5d20893a0ae8d63def17dc2a68d80cb5678087c84571d0fd2ff21adcbd4b",
         intel:        "c469e5203ba1399f2350a1fb33ea804175b5e0d1395b2658c14e70b536c355b9",
         arm64_linux:  "316b721da07de1c98baac624628142c39260bffec439b09d476661901eead94e",
         x86_64_linux: "72fc42274a315dedf9a22da020d96034ffb6238394f5c765558a29cf99b3be76"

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
