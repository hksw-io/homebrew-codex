cask "codex" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "apple-darwin", linux: "unknown-linux-musl"

  version "0.177.0-alpha.2"
  sha256 arm:          "e30101a51b9921c44e1e8f0c32d88bc8b4808bcf8341589486ed5e1cd726f3b2",
         intel:        "e8caab22b25858f78e8c244aaa43b8bf932ee9c35482fbe9b790bae25f29cbf4",
         arm64_linux:  "a2f53103f0d8cc07a535691f25cf7ef05a21c6ebed0ce7bfd096502a3460b3da",
         x86_64_linux: "70b2b988c06991e266ef391a3070e22f4cf957796bb1a5930eef5da44f01a802"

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
