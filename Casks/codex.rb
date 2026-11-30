cask "codex" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "apple-darwin", linux: "unknown-linux-musl"

  version "0.174.0-alpha.10"
  sha256 arm:          "c254b85286cc595e3e54b7981240234595412b027ca0b8167668930c22fc4c95",
         intel:        "98d9caccb1323c94ed48abc77610bd2d4fc376f3de650bf2446fd3361ed7fc2a",
         arm64_linux:  "4c8f6b144dcc9b92afc18797b5e79e349046b4ee14c8cb17cf1213a6f0450688",
         x86_64_linux: "6de7188ee37ac341200790606fde7cdb383baf0168689dcb127abe983faabaff"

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
