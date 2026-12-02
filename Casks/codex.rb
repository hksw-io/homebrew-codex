cask "codex" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "apple-darwin", linux: "unknown-linux-musl"

  version "0.175.0-alpha.12"
  sha256 arm:          "24600c49fe46a427b4d88669292054463c2e8b9a71c04c24192c688ece079557",
         intel:        "8c722f6fb99daa3f7d31c50e367a3c2cdb5c3a423f86658065925cd3cda350b5",
         arm64_linux:  "a85f6a79fc6a17ab140c561dba2e3ab79bc2d55663b72b5b55ff4ebcb145609d",
         x86_64_linux: "c4f70119594bf744c4dd23cc8cf9fd73bef60101c9e6387f7ce47e45f0fce93a"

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
