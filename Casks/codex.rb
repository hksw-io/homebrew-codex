cask "codex" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "apple-darwin", linux: "unknown-linux-musl"

  version "0.175.0-alpha.5"
  sha256 arm:          "b79d2a2d3b13d8c45a393ff980afd58ac20b0c62e1bf80c60b0dc63d446c9601",
         intel:        "514edca9b72a06797a633ea3d81c4328ddb401177a03519f6bb933175219fbd8",
         arm64_linux:  "b058a455b2fd59e21e29ee1bfe116a3685028bf0e3f1b747a31ba39746029611",
         x86_64_linux: "191253c808556e0a17b7e725ff10277a6373b1caafc613b4f9b4cc15c473550c"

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
