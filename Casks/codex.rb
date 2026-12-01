cask "codex" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "apple-darwin", linux: "unknown-linux-musl"

  version "0.174.0-alpha.11"
  sha256 arm:          "0f5c0185a46b83714aead997dd7aca01f84255e59c09194dec89a518ffb0b0aa",
         intel:        "efdea294b46f4e2ab6ad67d16174ac4e67abfc3182363220739615d0e321e963",
         arm64_linux:  "fdded967e95916a488eee1e9f772d4ae970b2af1e453e6572f3a086c1af4cac3",
         x86_64_linux: "cd75eb6790521ad46cec068e380dec7d7346cad745c9694e7ebc8491b7d0391b"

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
