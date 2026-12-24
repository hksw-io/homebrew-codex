cask "codex" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "apple-darwin", linux: "unknown-linux-musl"

  version "0.181.0-alpha.15"
  sha256 arm:          "07971ef555408e4b419a37ba5a8d8a4dcef63e054045cf9e61e5a75749e15ba8",
         intel:        "84d52fac57eccd664d48cc27485d8f0aa71647ec86b5cd4f824285dba632d653",
         arm64_linux:  "36d99b9faeeb4757429bceeb16b49e9fcc6fc9aba2167b14a51083f429aa8682",
         x86_64_linux: "42e213b1df0529250b9b6d51a821c8c706fe2ecae039ddb76909daf7eb01406a"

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
