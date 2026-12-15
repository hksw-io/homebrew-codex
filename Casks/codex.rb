cask "codex" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "apple-darwin", linux: "unknown-linux-musl"

  version "0.179.0-alpha.3"
  sha256 arm:          "dcdf13d6f8bab6e0421c458ba64e55cef74ea6ab7f740af986f3203b24642f03",
         intel:        "2d8aea0c040fe88521289c3b2efb51a8aee5fea5e1003ea555264cb3a3904d8b",
         arm64_linux:  "0ce809f3c823613198f1501afc4c043c1bf259f5d246f5fdec213cb8539f3441",
         x86_64_linux: "55d630c98db00a3ee3abe409fb5610553ef92df19d3cdfe0fe690c790c42f7d2"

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
