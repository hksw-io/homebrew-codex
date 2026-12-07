cask "codex" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "apple-darwin", linux: "unknown-linux-musl"

  version "0.176.0-alpha.28"
  sha256 arm:          "ba180479e61f77691b540f260fba2392cad13d510824b8b2d1b5ce0a5a57cd37",
         intel:        "b6f8d63b0bc378f8f93d3255ce7e9a61370d51569de7a8d24ed68e7c44db9164",
         arm64_linux:  "0a4167b28b13486305d4fda8c32dc17f354e78b92921b701ac66e44b9d64465d",
         x86_64_linux: "2179b087cb09517e8ccc88687d3a0d27655c577379ba479563b8c08c43e77ca4"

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
