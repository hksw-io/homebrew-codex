cask "codex" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "apple-darwin", linux: "unknown-linux-musl"

  version "0.174.0-alpha.15"
  sha256 arm:          "98296fed478b38b3f17d38ab7b2b8ad2f025abe2495477897a28df1a26d65a37",
         intel:        "8b9dc31c4fdd69552ef895d2db296f101f24ce7e3cfdcae18b3480b8382f72c3",
         arm64_linux:  "82bf99b71ecb70598b80d623581e3784935e5262f1c8e1cafb523cc9deefca4a",
         x86_64_linux: "cec3f5cca5af91571bf5cd8b5d04ec7452ff06fbd0138fcad4e6d987d92d5e4b"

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
