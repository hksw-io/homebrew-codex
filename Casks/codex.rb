cask "codex" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "apple-darwin", linux: "unknown-linux-musl"

  version "0.180.0-alpha.12"
  sha256 arm:          "86343b78c2ab8ef42390ff78570389e209c8cf968801e35791c403aa21af0cf8",
         intel:        "716c63ae255281238a48a5f79a495331ea53cfa45b305f0a8f78f75944970dda",
         arm64_linux:  "ff58f3be027947b273e6a568bbb979c0342bea4ce21ed62dca0587e8bb439a25",
         x86_64_linux: "b31e83bc4dc51210140ad02d7fca1c1deaffd0866129d1d75e645d5afc0204c8"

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
