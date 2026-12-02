cask "codex" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "apple-darwin", linux: "unknown-linux-musl"

  version "0.175.0-alpha.2"
  sha256 arm:          "094cd92bc7fcc85858c7d78534f530b798c59767cd7b8c9b634cf3e49622d4f9",
         intel:        "4017fd4c0030ebfeeaf87d2b243e7d02bfbcaf4e5b08b9c1e5b72024358e62fc",
         arm64_linux:  "81101cfb778e939275b149cf7d2881b968758955b8ea458d4bf428529bbee898",
         x86_64_linux: "2ab7ae8f776d5bdb686a85c5f254e65701a9ae0f252f31592b1cd5e18721331f"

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
