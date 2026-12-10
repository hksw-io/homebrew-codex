cask "codex" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "apple-darwin", linux: "unknown-linux-musl"

  version "0.177.0-alpha.6"
  sha256 arm:          "7527477a3f93f02cbf140e92a552459b10e2284a59a8c75c2aa3d6dfbe1f562a",
         intel:        "7d405aae254810684dfb7afba40577477713688c4c715c8340d20fbffdfc0088",
         arm64_linux:  "0ae017851f9edd1285498e26a9871a0b2637901dfe2802b4c4a704ff41f431ab",
         x86_64_linux: "ac6ddffa907d9a0ab53cc4ae55050e9cec92c74a64046c04d8840102d976c57e"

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
