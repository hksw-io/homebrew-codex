cask "codex" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "apple-darwin", linux: "unknown-linux-musl"

  version "0.175.0-alpha.23"
  sha256 arm:          "f962881ceaf0c559165873005fd2f135eda23b973cd64e94337068ba32245db5",
         intel:        "426f6748dda004c226311936f9c50b6b19508b1bc91eb2cd35898178de2f0687",
         arm64_linux:  "4efcd408bdc149f050983a06f9b0da637b71189c43c0a61030e98fbacb7896cb",
         x86_64_linux: "5f40dc8a9277b5607c76033c13660f5578d01119c755bfa655c5f7edcbd4809a"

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
