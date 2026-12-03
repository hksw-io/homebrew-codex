cask "codex" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "apple-darwin", linux: "unknown-linux-musl"

  version "0.175.0-alpha.25"
  sha256 arm:          "24c22a586e18cca0495231a82dbec77b7cbe793f70b1a127e569ec086792ac23",
         intel:        "892d9e9aa4c0b4ec4db192d58e7f102df38820d1b9a4423026de4c80abe50726",
         arm64_linux:  "529d77294423e26ce1b03aeec5a103024228decdb3fab6f55cf18c0d9f7f40e8",
         x86_64_linux: "4d6512e0d6caad31f3ab858847927ab49df0e4e93b878b79fa03ecdad5b5836d"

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
