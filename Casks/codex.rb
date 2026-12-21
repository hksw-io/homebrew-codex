cask "codex" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "apple-darwin", linux: "unknown-linux-musl"

  version "0.180.0-alpha.15"
  sha256 arm:          "60143f491962c4fa47c5515f201f81a1a68433e46456f526b185d5a707150380",
         intel:        "1a81505a09aad63a0872f668f6e70478e30b5cda1172ae3519e0f258d624bd35",
         arm64_linux:  "2d6ef716b17299537bf42179f2c3ab6454af7f4ac01bf613bdb57282586cc29f",
         x86_64_linux: "945c9186cf37542f18994c01540e0e6931684caad54537b45a6e89f5f435dbd9"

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
