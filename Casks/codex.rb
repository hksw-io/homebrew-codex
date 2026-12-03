cask "codex" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "apple-darwin", linux: "unknown-linux-musl"

  version "0.175.0-alpha.18"
  sha256 arm:          "b7e44129f7a3fc39a715368f141d668e052ba79b94a6a1cf981015e0f67e5d5b",
         intel:        "33fd6ead9c1734e22ba6a134f4bbf0a4100e76df508c07718bb5d7947089012c",
         arm64_linux:  "b7dbf0465f86a60874b6ca1b26888b3f8b818717ef54c71ce0ad45cd45c27a09",
         x86_64_linux: "96dcb60f3e2878baa27e17ad4fc9df242abcadeb2774be999e5a8a95c46963e0"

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
