cask "codex" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "apple-darwin", linux: "unknown-linux-musl"

  version "0.181.0-alpha.2"
  sha256 arm:          "469dcb0bf2c1df8e084bad5c98f6215d20efb6b698c902f6dcb514a10fddbd02",
         intel:        "ea72db369116ba1a0d7e486e63be9faefd3196985789adea033bd9a9f2615a68",
         arm64_linux:  "acdf464ec9d4ae674dabc4f4ba8886a3fbafcaa6fe87311424b6c4e7d3e8cdce",
         x86_64_linux: "dd801b152481cff3866ce789b330018d5fc0735badd7e4d63670aeebfdc559dd"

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
