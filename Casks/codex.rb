cask "codex" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "apple-darwin", linux: "unknown-linux-musl"

  version "0.181.0-alpha.22"
  sha256 arm:          "8418e05145c3f5e01daeedfb98caf934e8a0eae3ba6f23d37ec9229422bed99c",
         intel:        "425ec6f104fdcde49f2646fc22d859b47e784efb796d1aa24165eec686aba206",
         arm64_linux:  "13420bec518f5bf0d7e034af8fdc85f9c0c4dfb07eaa6eb67efa75a63f6d32f7",
         x86_64_linux: "80a2a04e761a7a32fe3861ae9bb0bce7e7381e260d95fc7e803a2803f5109986"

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
