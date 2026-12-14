cask "codex" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "apple-darwin", linux: "unknown-linux-musl"

  version "0.179.0-alpha.2"
  sha256 arm:          "b4aa15ef3538dc3ee9a70ba0d444310479fe0ff24a83004763bddf4bdb8d59e0",
         intel:        "85b6148f2c952b4639be7c96f9e6ce1881e62bd230a95e6b6f134c38669dfd19",
         arm64_linux:  "f0762572907aa05851c1801915c041a80a3238b15a55135882e24c387e9d7949",
         x86_64_linux: "6bddbf6c5a88d4d30adcaeec561b2cc4024c747781e93ec1dc147bbe42449871"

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
