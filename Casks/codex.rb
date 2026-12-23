cask "codex" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "apple-darwin", linux: "unknown-linux-musl"

  version "0.181.0-alpha.4"
  sha256 arm:          "6dd30d27f754d12d7b3dff573bdfcc5bf27d540730a2c74fa85dfc2c5fe22a00",
         intel:        "a3c0672a491a5843de3517ee89942f81b1d4f28a0572641b46a07d129661ed61",
         arm64_linux:  "9e5ac09852c9b06fbac5e93777dc87ebf2e544bb2b3cd90c91099ad9a574018f",
         x86_64_linux: "3d3c872b78d4df4d1169637a7cb36bffab47f431ad30227afb5552da1039b97f"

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
