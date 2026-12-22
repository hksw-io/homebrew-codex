cask "codex" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "apple-darwin", linux: "unknown-linux-musl"

  version "0.180.0-alpha.22"
  sha256 arm:          "62da3ff26bc42a1a3805f2f7869e628474d69d8637dd579f88af1d6baa1e5bd4",
         intel:        "326d1710f18fd29baabb20a77f57ce1ff6f530b56b71ee285a8381812372937b",
         arm64_linux:  "182fbc459051aa286994e607deea1ef4eb62ac1a770251ab93289312fc46ba64",
         x86_64_linux: "170c13695eed3f7d9c36a7f7e0b2a8dde041b771f14f64aacd59cf1427834b33"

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
