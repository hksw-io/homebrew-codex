cask "codex" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "apple-darwin", linux: "unknown-linux-musl"

  version "0.175.0-alpha.26"
  sha256 arm:          "40aa492fc5021b08005379eaf9db9700bc671be37f7423e8bdff10f7ee3935e8",
         intel:        "8081c1d9ca9de841b1c94c2ab22a70a95c2986cfd8bcfe2eb36ccae17165635b",
         arm64_linux:  "4c2b419123fb925aa3347bc61a406b837b96310bf18f6572115082e326a27f2b",
         x86_64_linux: "c94710acd94389d012a6ddc35aeaa23fc40aa69dbb9bb1deec039c146e80cb31"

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
