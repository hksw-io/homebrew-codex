cask "codex" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "apple-darwin", linux: "unknown-linux-musl"

  version "0.180.0-alpha.19"
  sha256 arm:          "33c4492a02c74d6feaf879cd8f86c962b52f464b97f4b3abe0c272f85bcaba8a",
         intel:        "ca68878f4644a640ccc0e639087acb30a342b53bd24aff070284f03095eb1c26",
         arm64_linux:  "64f866f31ff9dc34d5573faf90c4bc24734bd45d63ecbac5727d8486a717b70e",
         x86_64_linux: "e554c03d242ccd29c3325d021254452c8c438aca6cbbcfa6ddd8b777d25cde0b"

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
