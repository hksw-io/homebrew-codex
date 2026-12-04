cask "codex" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "apple-darwin", linux: "unknown-linux-musl"

  version "0.176.0-alpha.3"
  sha256 arm:          "e7b1f4fbbdff7905bc944f5a749a2a5c2ce06931ea3d4fa14bd82b729edb73c0",
         intel:        "55d65952c1e73c3aa9e91a8b4385482b64437c8236e48da4d45894be853fd2aa",
         arm64_linux:  "4ecbe0031deec0d4df7ec0999802ab752b20ad05db53a2db7b1f399bb452dbec",
         x86_64_linux: "8ba33619516d16ef1742bc5567d91c806139cd59fcceff3ace54495b29e157af"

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
