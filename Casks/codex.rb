cask "codex" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "apple-darwin", linux: "unknown-linux-musl"

  version "0.176.0-alpha.9"
  sha256 arm:          "f5f1ebb8d339c8ae7e95484fa442e92bd29802235252d3ac5e807cd8ef06543d",
         intel:        "fc0f11a2f5eb25f0310f0c4ba46bd3d8c727fdf998b2af2f8474c1c69edad368",
         arm64_linux:  "c8bd6d0564ecd62e38f66d3e4c232df7f40bc3f49a5bc7584728dcf08bc70270",
         x86_64_linux: "56bef09452e468a2ea2e0508a62611a07d9b123378a757b027c8e842b4225416"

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
