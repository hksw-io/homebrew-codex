cask "codex" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "apple-darwin", linux: "unknown-linux-musl"

  version "0.180.0-alpha.13"
  sha256 arm:          "a303713b5e6fc83eb34a787ea881c1837c5aa0829f2ec9b4dcba74651e729d63",
         intel:        "0b8054aa78186c279816e22ad72bca01c67db027bada2afaaaf23a9654850ebc",
         arm64_linux:  "e2e2d1136845260220200f2f592f77aea22da489b7412b1d5c84bc816c6bc387",
         x86_64_linux: "0460b0c942fb9e15a791001b45a23a42e8c4c8ce7de30b56f1888df4e38feb83"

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
