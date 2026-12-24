cask "codex" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "apple-darwin", linux: "unknown-linux-musl"

  version "0.181.0-alpha.16"
  sha256 arm:          "cf333b1ecfa98abf625a77c7be7066f3ae95936ef0835f5c6fd761404cece0dc",
         intel:        "f86786282d69d1988d78ea1ad9b5d7f7f439be2904dc5272a0d6e61d7b44a3d6",
         arm64_linux:  "8a27179b0d68b90ae979327e1c6c989fbcae8b093124a8f32b3a84d62b519510",
         x86_64_linux: "dc3fd90b52b2dd70c28a00b961248a670c7eba9cbad619674dd848331ba00696"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/openai/codex/releases/download/rust-v#{version}/codex-package-aarch64-apple-darwin.tar.gz"
    else
      url "https://github.com/openai/codex/releases/download/rust-v#{version}/codex-package-x86_64-apple-darwin.tar.gz"
    end
  elsif Hardware::CPU.arm?
    url "https://github.com/openai/codex/releases/download/rust-v#{version}/codex-package-aarch64-unknown-linux-musl.tar.gz"
  else
    url "https://github.com/openai/codex/releases/download/rust-v#{version}/codex-package-x86_64-unknown-linux-musl.tar.zst"
  end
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
