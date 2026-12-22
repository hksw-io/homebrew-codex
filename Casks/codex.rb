cask "codex" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "apple-darwin", linux: "unknown-linux-musl"

  version "0.180.0-alpha.23"
  sha256 arm:          "739da18167ecb615c398ef5233b1bc827c030f6d90ec8a92a0f03178b6aad429",
         intel:        "d376a2a2a977a512f80ae49d1e302ed04c5f337b7ebf7cbc1c37cfdf45092486",
         arm64_linux:  "39361fccbce0977ecaf4acfee10f61d1f6bf3313369116e3226b87f38ca60b88",
         x86_64_linux: "e29305373fe9637eaec89f480bd5574adba56bea2ff77954b836ff1f38b0152a"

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
