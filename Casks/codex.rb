cask "codex" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "apple-darwin", linux: "unknown-linux-musl"

  version "0.175.0-alpha.4"
  sha256 arm:          "a7932d40018520d7969152832ada281cf49598c8117076f2f6a2931a53a4a961",
         intel:        "edf807f39f4577c04d4c20bc8b53f3a925828d2f56dd0e11875402d6bf131c0d",
         arm64_linux:  "63c3c479efdfb5ea8fd3d730fbc75042d96c0d79d0576b640077561a6c1cd622",
         x86_64_linux: "077c640623ef95a7de40e70264f9d87a79f829ac1ef490176b810323b5eef70e"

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
