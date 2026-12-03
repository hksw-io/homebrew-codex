cask "codex" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "apple-darwin", linux: "unknown-linux-musl"

  version "0.175.0-alpha.13"
  sha256 arm:          "a0d148d9c6debc65a04791bb275d75f212fef04460e0173c51a1272bb88b30e5",
         intel:        "89115e487fef352be6ec4c80db173a7d749c04bdb4579fc6aff56f8002506464",
         arm64_linux:  "16ca74f1ec786fa706c9fc8a14699a9ccc02925ed3b32bf0fd8443efb28430a9",
         x86_64_linux: "1b673ff752fcee66a199597f7781f12d1fd1f4bf86ecea8dd35613749fd56264"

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
