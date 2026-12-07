cask "codex" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "apple-darwin", linux: "unknown-linux-musl"

  version "0.176.0-alpha.30"
  sha256 arm:          "6c5f13ffafd73fabe5f3e241cdaf1db1bde83f2a3a1785ca0b28c358147b34e6",
         intel:        "8db49e0803067b0e92b7f56a3fda670e6a091236fc6184255e6d0ef7926a6304",
         arm64_linux:  "c147aa86e9a3958960fed7a1f6ca548c5b5c26ea111b64f5497cfa0e43e97d29",
         x86_64_linux: "653b15248730bd0362cea722737647ed095c7fafb06e809fb61eb26445ad38d1"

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
