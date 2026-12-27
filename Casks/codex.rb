cask "codex" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "apple-darwin", linux: "unknown-linux-musl"

  version "0.181.0-alpha.30"
  sha256 arm:          "0156209a74ca14d3c05216c794a1ec594dc82f131b98b6aeb5b33fd096f484a8",
         intel:        "6b1101470ec2df4a8cdd0c0a879484e5cff0872f813b94e7b05c32a371696f17",
         arm64_linux:  "9beb54744ce4f19d70013bdf4d90ac46028fbede6811344d4242873bcfdc8c5b",
         x86_64_linux: "b3d9ff2cbf15b7ef692af46ce75e4fb7a0c63149a5d958682c25a319dab2005a"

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
