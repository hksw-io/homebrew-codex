cask "codex" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "apple-darwin", linux: "unknown-linux-musl"

  version "0.180.0-alpha.16"
  sha256 arm:          "487ce9d3ceb124468192082bfcd0c2c70105737d01bc8cbd1811978e8ceeb9db",
         intel:        "21b51ce079b3c6ee0da2c34a7a7b77abfb1626a162a1b449661d0f9f46be757c",
         arm64_linux:  "68a833759997e5319df5ca5894d97b10e3475fe4a0b32717f4a68622e9b752b9",
         x86_64_linux: "2549a2adc819aedd8bbbbbe28f578c674b8607776d47b58e45195d0c6c068a6a"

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
