cask "codex" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "apple-darwin", linux: "unknown-linux-musl"

  version "0.175.0-alpha.22"
  sha256 arm:          "3439dbc79bff8fb03ad328d198461c5425a7b550e5494f4fe5aa079d1e4e5081",
         intel:        "cbdce64887b586c1b7296ccac1f7a3bb01358e86d1fc08113456fc122b670c00",
         arm64_linux:  "aae4a2335ea1deda861c08f5a9cf6b1e06de2f0833432799c8fce2aafaa90619",
         x86_64_linux: "37d0083dc132a15c823df4057cc23c57e177d0270c9ee17de16282afc92cb2cb"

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
