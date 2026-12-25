cask "codex" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "apple-darwin", linux: "unknown-linux-musl"

  version "0.181.0-alpha.21"
  sha256 arm:          "dacde607af8a82bfc8c4442208093cdd95a6f4cfd07cb1bbc17d3406af2cd3e8",
         intel:        "cc979b76605033c905d1dcd8082e3a034fe1ccd541067e74f30e0f6436b234fb",
         arm64_linux:  "1ce4c2eed628f52e7d919d069b827a41fc1b59421eb2a8780d7f329923f94aea",
         x86_64_linux: "36cdceb2dea93e120a82556d62eed2b1762e3e667d7767fc48bfb3e8734ed76c"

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
