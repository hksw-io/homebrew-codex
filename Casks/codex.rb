cask "codex" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "apple-darwin", linux: "unknown-linux-musl"

  version "0.176.0-alpha.15"
  sha256 arm:          "d47ca9424cfef62f47d3e92c255720db49b1d2adb28e143eaf2c6c3240718fa5",
         intel:        "ee35b0da5ca081fc1797dd09aec2ee16f1640e503f8bbd8059f58d8a4a9229ea",
         arm64_linux:  "d19445a91800f03763e9da66ee87da689d5d07cda3bb9ec710ca9ad137c108f4",
         x86_64_linux: "3e78a72f52a4a51e110ad2b634ec1accb91c8d788d65b147566c80bbb053fb2d"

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
