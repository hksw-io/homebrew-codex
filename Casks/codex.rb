cask "codex" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "apple-darwin", linux: "unknown-linux-musl"

  version "0.176.0-alpha.10"
  sha256 arm:          "6a160b2e7b801b4896019338f018b14d41a7382d605643eac59dea97b49a80fc",
         intel:        "1e84a4710f4d0047f1c0a3d110cf9ba49a843e30fa117305ae57790f581082e6",
         arm64_linux:  "42a56c5277840fade91e98d8d329105c698cdffe6453a3e5cc095732b09edfa3",
         x86_64_linux: "8905fab41d72693d251766d6b0c736834dbd45e5e4dd137f9ddf550cfb8d9e9a"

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
