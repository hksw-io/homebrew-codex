cask "codex" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "apple-darwin", linux: "unknown-linux-musl"

  version "0.176.0-alpha.4"
  sha256 arm:          "9773f45bb17af2da583c2569a103d4a9691905a022d1088c19788d3d60dd6620",
         intel:        "7aacbb2e29cf953cc8f946e1a62a932944beca55c4b2331c29da636f4bcfe1ca",
         arm64_linux:  "e0f43b5913f3ac407bff8a53b7b7c10de3bfe428ad89a0a377a6eaac5bd3cb3c",
         x86_64_linux: "0c16c0c71944bd4b056a300e4994211f06d8fefefdf8e50eed8d738dee36d7e5"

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
