cask "codex" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "apple-darwin", linux: "unknown-linux-musl"

  version "0.176.0-alpha.40"
  sha256 arm:          "e2a34d9a70f6f51406e1895f5daa3f622b42aef137f3d6877cfd8c97bb5519d3",
         intel:        "49be9d3344a34b63baacacd0fbcc05655421e531faddfc7ca96e3635cf3425f0",
         arm64_linux:  "d43b9c57f34b177ddcd3d4270d8dc2ac0fe51658607f4e3b3f6ca27c2046d64a",
         x86_64_linux: "cdaf116d3a7102146de2fb4917b0cc4bda4c53ee29ea28ec2913e7bbe0f626e0"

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
