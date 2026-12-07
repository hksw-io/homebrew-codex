cask "codex" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "apple-darwin", linux: "unknown-linux-musl"

  version "0.176.0-alpha.32"
  sha256 arm:          "1c7750a9e8fed2aa2803ee2cc1c34e9eaab45a856b20208ade130c4ef1933bf1",
         intel:        "40c4ede4e32bd377d8c2f7cffd7b5e6e5c7d12fcf2b462ba6b074d3286c8a45d",
         arm64_linux:  "c6c67f39910a687601abc6a3f1708c37e87bb58f3e5b591f51d5f0b75e738bbf",
         x86_64_linux: "52c518c4a5ecddab9d7afe0ea5ab533b2def2699f66140396d80ba803be7982c"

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
