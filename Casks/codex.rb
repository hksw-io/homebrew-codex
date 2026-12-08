cask "codex" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "apple-darwin", linux: "unknown-linux-musl"

  version "0.176.0-alpha.44"
  sha256 arm:          "d188f5cdbe10a1308b59a9a0e7e8ccee5fc7e9c9af17d1f8fe21d02d01860798",
         intel:        "9fd055adff6072fde862faab885b5410ad126b49c6ed25a6785f49b706487dff",
         arm64_linux:  "f3ff594322ed4b2a000217b66f4ae282cfcc01b7eb4300c8fb9d746ea176d9ec",
         x86_64_linux: "06874cb8ac58010248f734351de8b1aadfbd3a5695d9888997d3b3b3de34bcc3"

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
