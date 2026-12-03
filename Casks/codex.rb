cask "codex" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "apple-darwin", linux: "unknown-linux-musl"

  version "0.175.0-alpha.20"
  sha256 arm:          "baf3522c478642e71e84904c0778a43e7094c7293cba357c77cae61d6adfecb7",
         intel:        "e4f007300c691f1cc56089bbdfe1695ae112a275a82bfbd4a6a0a29d33d560ed",
         arm64_linux:  "a3f78a04c74027e8dcb4d3fd2dc7819e5c831ea89e96015cb5e01c927c69196d",
         x86_64_linux: "a0e7f71923aa2ed7f7306d762151d90708d080c53ad6fd0c19dc4294f47fa052"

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
