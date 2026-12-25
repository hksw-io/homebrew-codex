cask "codex" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "apple-darwin", linux: "unknown-linux-musl"

  version "0.181.0-alpha.20"
  sha256 arm:          "78ead3a861ab62ff53517254edb8a9e95613e4d0bfd08d8dbff302094652f50a",
         intel:        "cb12c1eef8a3705b98ba18194f8dd39ddab61ae6cb6d33005e4a4aab01f3f805",
         arm64_linux:  "df17397341aacf76fe6e85eba16e4081e3befe3561de4515b9fd8540bcafa999",
         x86_64_linux: "ce7a7663ad9e5a581ec4e52b46970f3768decac4f1ca242dd7feb81743107430"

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
