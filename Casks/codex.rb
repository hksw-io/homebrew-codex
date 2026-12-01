cask "codex" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "apple-darwin", linux: "unknown-linux-musl"

  version "0.174.0-alpha.13"
  sha256 arm:          "ec705e1a516c46904ce77ffc1c3fcefaeba9db950d02024a43bf6e79b2af5479",
         intel:        "b84761e21b0e5a0d4f04da0d9493223585a416b84164d8ff82d6d2dd92666e40",
         arm64_linux:  "36e58b75a507084cd57c7b5def7fce9347971d3eaaee3c9f353aed31e695f9c6",
         x86_64_linux: "753a562cb42cbcd0f580d04f6036f48d4387eb653b14cfb27a88ea6f6cad253c"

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
