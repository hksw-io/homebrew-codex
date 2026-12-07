cask "codex" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "apple-darwin", linux: "unknown-linux-musl"

  version "0.176.0-alpha.37"
  sha256 arm:          "9964cd9efdaab84fef96af7c47a31d723ce59988da9d4abe072828872b88e528",
         intel:        "0f156f5c779c76abad09ca418ef25115a2d39d7be457e9f02ccb4a2be167601c",
         arm64_linux:  "228cd2ad886d7564cf077dc6b292be89f1ab5111ca0a73e90d554c138c03bb32",
         x86_64_linux: "4ce416d987157488c2acc0c25e81c95151a45bac1d67758db4f438fac05adf33"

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
