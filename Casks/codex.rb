cask "codex" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "apple-darwin", linux: "unknown-linux-musl"

  version "0.181.0-alpha.13"
  sha256 arm:          "60413ce058ac0dbf209b54ef9cb5c82b011400a9b734c341c10770c09719b55f",
         intel:        "3bc4fb60ab932d4c25dd1194b8225aafa2e2dccd51b5cfca4bf1a2abd9d7c887",
         arm64_linux:  "3f312962713ec37f0b27497c15721cccadbb826738466044abe78ae98e0d8dbd",
         x86_64_linux: "9f084c632e009f136b4c531b171b7d7c4871b62e6fd74197420751a48ced1218"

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
