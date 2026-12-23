cask "codex" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "apple-darwin", linux: "unknown-linux-musl"

  version "0.181.0-alpha.5"
  sha256 arm:          "759e124e5c06ce9cc9088ac139f3e769355d9fa6f83ca661757e6a3fccb3371f",
         intel:        "531dcf77eefc515f83dfbff8b276aa98c4232430f85e57606dd0ebd8ea6ff682",
         arm64_linux:  "6305041a32c200c3987bc1c4c2d115fded1a050978de7f5fdf7e6ce97881739d",
         x86_64_linux: "44e48f3fbd83ee98c6f2f02b60fe4430860d11f4badf467bba80dd49816e9e24"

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
