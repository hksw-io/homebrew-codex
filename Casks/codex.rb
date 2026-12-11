cask "codex" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "apple-darwin", linux: "unknown-linux-musl"

  version "0.178.0-alpha.3"
  sha256 arm:          "ce70a51ac4bba5327f41edb10dfa8c6949c9dc2c519b14be79a0c7335980a33d",
         intel:        "31a056f6db759b9a76753c63e9e7a0ffe919d34aba755113c006ce15ba319e06",
         arm64_linux:  "d6eb95b3630890be48e1cc39a8b6e4894eb0443961c84d037b06d101bc8c072e",
         x86_64_linux: "01b59b95f926cdae3b14c1bffcb9065d291f3bf7e72f35b27e66054a86ea6661"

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
