cask "codex" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "apple-darwin", linux: "unknown-linux-musl"

  version "0.176.0-alpha.8"
  sha256 arm:          "71f086fdc96f49999556b6c48f15bdc2110900b1dc61572dcfd241ac757488bc",
         intel:        "c4dc0dc47b93d37af9eabf484b49a1ac244b7127e46d80b81f052fc1b71b4b08",
         arm64_linux:  "cb6998631750524ced7e47e18bd59bcfc3c32fce79a61869f332511466b99c45",
         x86_64_linux: "3a6e26de1bd716172d983f9fb1236987f3e35beed8ad4fb429368692139b0982"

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
