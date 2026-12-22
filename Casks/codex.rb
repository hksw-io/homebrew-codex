cask "codex" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "apple-darwin", linux: "unknown-linux-musl"

  version "0.180.0-alpha.20"
  sha256 arm:          "5243ce50135790bdcd2245c2f9d26a4c3a1d85adfb0fa38beacc5586ff81c4bc",
         intel:        "ef9e2d698e0fc73c1ec8731587c0ebc08580c449529208bb8800a74419b339dd",
         arm64_linux:  "374162cab1e451678db5827c27ddc14681591c7eebea83b666d55248ab691123",
         x86_64_linux: "2971a0044aaab6538896481e7ad022a01a39b08ad113445a0a92724b07c456f9"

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
