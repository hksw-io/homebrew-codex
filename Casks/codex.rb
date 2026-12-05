cask "codex" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "apple-darwin", linux: "unknown-linux-musl"

  version "0.176.0-alpha.13"
  sha256 arm:          "01d2cb20f26523b4bdb65f4597865ad63a371329c2d01645e28f12be6b14305e",
         intel:        "eee0d32846e8f837ea6ab154ab8ac69541c44235926342d1d0dde5f49c111f1a",
         arm64_linux:  "f93a774f3175eac6129883344bb9775046c001fd27deafd2541ff8f39fd1bd82",
         x86_64_linux: "4451bc1067ac9df26e99950cb83dcd37ec5d7a71ecad0284525f76253a5d83a6"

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
