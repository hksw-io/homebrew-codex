cask "codex" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "apple-darwin", linux: "unknown-linux-musl"

  version "0.178.0-alpha.5"
  sha256 arm:          "3bb70d77beeb49ac5182417299eb7148676cb6bcbebda6d116a41e6beeb9214a",
         intel:        "7fb65330e58fdbbc344601fd627b4c7e3da524168cb287ccabe3e8da816db2bb",
         arm64_linux:  "c53fa001141e8c71613a018926f92cde2fabbdb0e94647a79b27bf91595d3a15",
         x86_64_linux: "58f7f094a8a33e0ff6c6ee5b0c5f77c8d629f2e0aa99950bf61ab03a1068269e"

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
