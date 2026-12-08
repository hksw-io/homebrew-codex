cask "codex" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "apple-darwin", linux: "unknown-linux-musl"

  version "0.176.0-alpha.42"
  sha256 arm:          "8c9bcacaf909cb44e19afbed64ca7183a3b4582e17f1ecb7f0b10d89f5077dbc",
         intel:        "23e3f20f1ccc231151ea634c1cb1f2aec733fc4a70af9862c577998c4739b567",
         arm64_linux:  "4aad8e66ca9441d36386f925a95c9e778bec5d0e70665f2c69b9a3b6f2d12149",
         x86_64_linux: "85e11086feed56d81b09b3ba9019067e79bb647ae88f1c169e7fb7e8c65ca4ba"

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
