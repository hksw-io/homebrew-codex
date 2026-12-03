cask "codex" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "apple-darwin", linux: "unknown-linux-musl"

  version "0.175.0-alpha.24"
  sha256 arm:          "e1085e71bcf518c1bc159a2171b34464571a8de35149d8dff1eba7351fc6e7ab",
         intel:        "a37abe9eb6df40d467167446eb5f14fa38af92087980c0b1815b61314b1fd9b5",
         arm64_linux:  "a9ec86bc807c4be34f51a0aa423844597777cf2159b4cdadf9c31eacbc939960",
         x86_64_linux: "3916a68e44e8a8cacda5309c761de350b678a178b0490ef213a2278d840eaf4d"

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
