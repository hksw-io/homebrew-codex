cask "codex" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "apple-darwin", linux: "unknown-linux-musl"

  version "0.175.0-alpha.3"
  sha256 arm:          "27a89122713d4443cf0b5d3e7b6fefcd785fe3c6ec83b5fc630e920701c8890a",
         intel:        "d7c9a017dd1316ca446567f32810f66f236277b467b4f374ec0976f57949bcbb",
         arm64_linux:  "33eb269090df0c301abde2acea372bc9781f3d587099c61acb3d8f63aa78ffa7",
         x86_64_linux: "80b8d11ed2033ad873392236c9a27c54794f6710606f8e8aa1aca7a8a2b3d6c0"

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
