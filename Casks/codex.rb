cask "codex" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "apple-darwin", linux: "unknown-linux-musl"

  version "0.176.0-alpha.22"
  sha256 arm:          "a6c46fff21a0dd5c81136f8cdb9f2dec6cce91866bc14a4cbc4120eee7246320",
         intel:        "ed7e63a698ae453d5e754be7f89b25966b7314886c345343d2cdd03508c4bfb3",
         arm64_linux:  "17977600a1a68088cc26e83c56e3f56d442979286bec0765c65a5ef3cda61e49",
         x86_64_linux: "cbfbce6cb733774f291481bddb5be74204e98d1a8ad1425b5afad9c7edf4cc64"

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
