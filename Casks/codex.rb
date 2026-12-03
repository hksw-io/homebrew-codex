cask "codex" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "apple-darwin", linux: "unknown-linux-musl"

  version "0.175.0-alpha.16"
  sha256 arm:          "ca12373ce675d81ab26368b64970a933bf81d2238ee2ab67d7915ab80bf5433d",
         intel:        "6d4de9613b5e75a5708fecc64817ca22b01468e716345cafb93f6241b03c945a",
         arm64_linux:  "9f9dfaf48e31cfe4f7d3cc9e5d627a7f744eed3128fc2ae6db030abe30603998",
         x86_64_linux: "401d366cf2806c4ee0d49ec37e7db79d373dec5e7f1b546cce5f6e3b9ac1cdfd"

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
