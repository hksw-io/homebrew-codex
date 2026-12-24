cask "codex" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "apple-darwin", linux: "unknown-linux-musl"

  version "0.181.0-alpha.14"
  sha256 arm:          "de27d1fe1ebc940fb5ab74f0dc7c3e11b2d6d53974e905e6105b8c2ef31527f1",
         intel:        "3801b6efa040105f58a22effdee8ac1e173a94d38ca087aa52720ed6ef4525f4",
         arm64_linux:  "e192b69932c43d4aacc24896126f70b55899333b21328b3d0d7e1d94fffc4c87",
         x86_64_linux: "14135dba370fd421cdaf3844ab9d0541771a200685d1b2bb4bad76e671b19cfd"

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
