cask "codex" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "apple-darwin", linux: "unknown-linux-musl"

  version "0.176.0-alpha.21"
  sha256 arm:          "94c5c73d83e7124321977b64504f515b135bc1a07616dd94579eb175d14bba07",
         intel:        "b1f0d29df55ae0e483b6e9280a2d894a54372d7594f68c257f41e96b77cfc973",
         arm64_linux:  "b7bf39fc94c5bee9937cc2a6fc65f4789a69981599267705a7103d745cfa536f",
         x86_64_linux: "678708110abac6a59d406c20ddd9e299f911b3fb097d26fa00b37d4ea485bb23"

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
