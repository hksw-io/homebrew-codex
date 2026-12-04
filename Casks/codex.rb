cask "codex" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "apple-darwin", linux: "unknown-linux-musl"

  version "0.175.0-alpha.28"
  sha256 arm:          "5497cb14346b87adaa46673e15f2a97d9131a73e857124a50d8a61fb5089715f",
         intel:        "86dc2b11847b7e9de97e9897b255e9b178a55764217359be4ce484b90b6ec389",
         arm64_linux:  "733a7462b1a659b941895ff540820bd4b8b7d04c367dcba33062fd672257e55a",
         x86_64_linux: "2e179fe01a96a284cff0039d73ee464de3099284836da5983629eb625bc540af"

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
