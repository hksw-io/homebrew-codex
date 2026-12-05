cask "codex" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "apple-darwin", linux: "unknown-linux-musl"

  version "0.176.0-alpha.19"
  sha256 arm:          "10cc718ef46b16cb4906b1d8518552dc92eea6b19f844cd58e5a90dabf769f01",
         intel:        "bc3a7d6b0c8896f345649ba7ccf0a3a3cd0d87b3f773290ccd5d5eb0e53f2bb1",
         arm64_linux:  "f24a1267254d00d1b2e799922cc6256f97c62aa56a7dd70e3946d48363f55a04",
         x86_64_linux: "47dc5d54ab4291daac05e23939839ce6cf9896b089ddeb3f76008ee025068c7d"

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
