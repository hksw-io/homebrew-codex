cask "codex" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "apple-darwin", linux: "unknown-linux-musl"

  version "0.176.0-alpha.16"
  sha256 arm:          "031d118c117bfde1f3da134af52962a4d27b43402841952641ff9a7d2d5ac8f8",
         intel:        "ffc6f6e6b796ab9208502397cb49887abf6c561a5e76613432744ebf0dce1712",
         arm64_linux:  "9e0766589697c5e1e41222f16167c827705d614d599a4317306a891633567fe3",
         x86_64_linux: "bff8ce5d524bf7fa61c0f6820cdab9b597f760a137a37b39c2af01c1bfe47597"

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
