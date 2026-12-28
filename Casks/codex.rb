cask "codex" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "apple-darwin", linux: "unknown-linux-musl"

  version "0.181.0-alpha.33"
  sha256 arm:          "cbaefa3a55d2a3ca494fbae81b79f6ffb899f5295faee0f3b819c5c6548f9c35",
         intel:        "9547124f7b54eaaa4c64b1180530d804cca57eb09be4bedb710bef50c832b49d",
         arm64_linux:  "2c5105e80f07bea5083165a585c712c9fb15da90b5aa423260ed1cee76de7bfa",
         x86_64_linux: "c8345a0f95367bdb6924ef2475b6e03886f4e4ec0640b650c14dd65702c6d54d"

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
