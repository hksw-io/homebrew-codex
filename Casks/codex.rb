cask "codex" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "apple-darwin", linux: "unknown-linux-musl"

  version "0.180.0-alpha.4"
  sha256 arm:          "06cb18b4947a9c1ab5eee2f8606a6c1213d0ab2b2a8af85e6a51d34d600f9c58",
         intel:        "f1ebd657969fdafac24a0f739e01465b450727284379fa3d84908fe2ff547b11",
         arm64_linux:  "83f39d8e4f13b16b113fa360ccc0553c2426d579996f6eb41262697fee8033e8",
         x86_64_linux: "666bd0f18f8aac1bda2ce81b1a3728e46813592856074d69b9f0152833b2e30c"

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
