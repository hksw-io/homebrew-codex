cask "codex" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "apple-darwin", linux: "unknown-linux-musl"

  version "0.180.0-alpha.26"
  sha256 arm:          "80a77078f733667ecfe2e2e09c8aba4f1ff4cd765f99f8b4746c21ee1d9db1f3",
         intel:        "f9a436344e419a1ef414dea775c8e51fe28039d19c6dc14c40ce1699f8170ce3",
         arm64_linux:  "e20bf44eb9aa6503827dea14577a709ff1cd3a6d386fff2fed2d778a9091c30e",
         x86_64_linux: "a4ffa3ac7e0845417d20072b8df380f44c481f84b8aa257827ac533077a8c14a"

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
