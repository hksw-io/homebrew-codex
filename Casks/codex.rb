cask "codex" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "apple-darwin", linux: "unknown-linux-musl"

  version "0.181.0-alpha.17"
  sha256 arm:          "aad4b1e5ea277b749467b1870576bf65ea8747e8f117b5f05ecadc326e0c53e4",
         intel:        "28e06acf2dc8e9b2247f07e0ef3282bf4dd41c890ead94289cc1190a1a804247",
         arm64_linux:  "e8f8e8807d15b60e16e65be9ff8d092546ce871d0bd89a1b260dcbb63f7727a4",
         x86_64_linux: "0a642bd6f7ac08dbb2a5dd8b9dbee4bca86d3e1d62334a29db0462c5bf3f01da"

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
