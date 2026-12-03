cask "codex" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "apple-darwin", linux: "unknown-linux-musl"

  version "0.175.0-alpha.27"
  sha256 arm:          "c23407eafd7958de0e9bf9ac4929827917b2adc66e99b39cd3f1936c925a1e9d",
         intel:        "609205802b2b4b851127f0bec401b0b707cd4eb727333e709eb93cfbeba05271",
         arm64_linux:  "a5ddb4deab0c6907a2a8fdb4cb728e26920e50acdeaaad62f1311c4de23648ec",
         x86_64_linux: "760585df3215b52fa205185b11ada6a97272b81f7e9288eaed4f1205bc5abee1"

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
