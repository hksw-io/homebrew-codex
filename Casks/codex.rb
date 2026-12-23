cask "codex" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "apple-darwin", linux: "unknown-linux-musl"

  version "0.181.0-alpha.6"
  sha256 arm:          "19b45d86f1cd49cbf1a25c1338d28ee7b5d1ac770d91cc5716ec0a6730258141",
         intel:        "4e66e0eff8a647782499508d602283dab3745bb321c058a8ca64a6eddce3d7d6",
         arm64_linux:  "e9c86e6e3c819cc316d79681f11c77bae85a806521d33a591e6c27d7ad262c36",
         x86_64_linux: "9d8bd839d9a1b5ed905302b8e78e9b1af88ee2f7ce492360ccfe9c3f7d335fab"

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
