cask "codex" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "apple-darwin", linux: "unknown-linux-musl"

  version "0.176.0-alpha.43"
  sha256 arm:          "da4065194436d010bf3e558c8b02ae4ea9d5103519d268ade6c288e8f79f14e8",
         intel:        "7f88532b14480d9cda2ab044740d67f5a92cef9ba7ef5556b3bb7fe4a2ed6584",
         arm64_linux:  "f5594386dde3bad88c72c053301e2a30e0993068cef196ef38c162b55a3ff877",
         x86_64_linux: "21f5261ec0c0b0bb801422bc298885b3b632ba3e49ed35d8013014666d31c17a"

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
