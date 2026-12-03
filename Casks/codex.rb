cask "codex" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "apple-darwin", linux: "unknown-linux-musl"

  version "0.175.0-alpha.17"
  sha256 arm:          "cf9e640f64a2d9596732b3cd162c60c255d13e17b283023f015ae03a527b98a2",
         intel:        "ecd8c7c11c89a13023a7293b6c28ed6a52bca5ba0f1bc33e43f2a511cc62be80",
         arm64_linux:  "4850f769bdc3854eee0bca995f2dd54f8f0648a87605844550af8391b245e58d",
         x86_64_linux: "cd2a51b0c177fa97a5e630df66941bd1ec7b7550351596c69f38a3806dfdd2d9"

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
