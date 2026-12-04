cask "codex" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "apple-darwin", linux: "unknown-linux-musl"

  version "0.176.0-alpha.2"
  sha256 arm:          "02ad392c43d8d68b32794a3181c27199b15f53ae76c151c5611b275df82d91f0",
         intel:        "106685cff13dd90c52e0ad74a8de1d8df8b0cea2a93fe64f4ee522d348e3259b",
         arm64_linux:  "d41a5472c0b14ffa230cb9375bdef29be12e2172602edfa8ac9fea39eac5b3f0",
         x86_64_linux: "14664bf3ae669bf83f25c3c1d83a61f4d21bfc097105a5b6b8a9a2a4fb2df0bb"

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
