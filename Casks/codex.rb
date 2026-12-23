cask "codex" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "apple-darwin", linux: "unknown-linux-musl"

  version "0.181.0-alpha.7"
  sha256 arm:          "f542d16f850c36350c5c8e8ad35b9981ebf5a06a954cbf6149ca2ebec03d3647",
         intel:        "b9f07bc8a21d016df3674dd37e20f0adc037803563c41a3c07aff56b2b419837",
         arm64_linux:  "52412bd77d1f108ac2cc4ce5e7cd41177cd5de565868cce0267b21539c5e0811",
         x86_64_linux: "e8c5997c22414a8573ac5cec002eabb8a35a425f4da4262772d9cb2ac33ab5c1"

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
