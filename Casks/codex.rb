cask "codex" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "apple-darwin", linux: "unknown-linux-musl"

  version "0.180.0-alpha.8"
  sha256 arm:          "5491c76052b6e6ddbc05e5ac9d5543cb994959d56bae12d520bcc31d47ef5f51",
         intel:        "568d0ff63a64075915ea3d285168aa230fabaff238353165e1978a65e354d6c9",
         arm64_linux:  "40951ddfbc5eb52fda10ac523898b05ae078ac4413114ef144ef048033fca789",
         x86_64_linux: "7cb049214aa235d38f5e5269e504de9e7ba572797400a96ba4e6d4bacad8fbd3"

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
