cask "codex" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "apple-darwin", linux: "unknown-linux-musl"

  version "0.181.0-alpha.9"
  sha256 arm:          "8e3915e88c3811e637991ebc3c31ec0a607aa1bff26e9d6dea17a0b7ee2df6ba",
         intel:        "3a9d5429bf4c722c4fd676cb82a7f1579d7d71424785a7115307c8b0d8761f99",
         arm64_linux:  "21cd66edd3c9ab02d80f1f0b1fcd1c179d9fd04616c783ef139de64e28a94e8d",
         x86_64_linux: "f6a03fda444076975d91a6800dc4e4d58f7aa6ea78600ee88ed195d3e643ed2d"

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
