cask "codex" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "apple-darwin", linux: "unknown-linux-musl"

  version "0.178.0-alpha.6"
  sha256 arm:          "aa8cee80cdd232430db4bfde50d4bdf6b2dbe05d57343e66617da929332b3ffb",
         intel:        "a3120c513ca5132ec6bb9d724ed877ffd40be01d27117aba692c60a79ced589e",
         arm64_linux:  "e47213bd36d99313a9464bbae34ee79510d6774e2862ced4fe4b7502f250a5df",
         x86_64_linux: "fd9244c3d412b5e2b5cb0ba7cb7c9f43304b9f18bd9a478c7165024c86c993af"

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
