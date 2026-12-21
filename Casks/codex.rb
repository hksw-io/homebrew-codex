cask "codex" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "apple-darwin", linux: "unknown-linux-musl"

  version "0.180.0-alpha.14"
  sha256 arm:          "80787c2fe20208e7ca32ef0af5e75e66d02d7f5157b0a73e8dfd8ef0abc184ff",
         intel:        "ab8c055280ca911bddcaf0854a8bf346f063297c61742215385dcced74bf47df",
         arm64_linux:  "cccf25bfc410c8cc371558ede333e975429e37a0fcf6fc34a764fe5cee4dba99",
         x86_64_linux: "d20d3267588340a622d7e5a3917af02cc0d6696303d3ffdb3278cf6090d8c439"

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
