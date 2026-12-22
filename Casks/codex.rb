cask "codex" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "apple-darwin", linux: "unknown-linux-musl"

  version "0.180.0-alpha.24"
  sha256 arm:          "c1658c64987b74bb6c689ad40cebec9112a072f8b8a89aa93856a6aec9f67ea0",
         intel:        "e8bf9dd54bc19282b7bff5a177827d586eaea1d13188596155551a1138efa780",
         arm64_linux:  "471ed63fc2eaa865068edd969949a9e44a2396c2926a9cb221392a34b8ebb6f0",
         x86_64_linux: "18c040e9a975534937182c7e7751e521b4a108199b94a3c6c060f60698c0d41b"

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
