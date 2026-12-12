cask "codex" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "apple-darwin", linux: "unknown-linux-musl"

  version "0.178.0-alpha.4"
  sha256 arm:          "0813ee14ded1fc41fb558c99ed0333e06bd1fd34c69fa3071f09ddfaeb0c092d",
         intel:        "3801453beca6ea8b1e14672291bae3712dbc23fb2ba976196da1bc5a7d42db4d",
         arm64_linux:  "c06790cfb9db706856763b586a240dc927721e25a27be1bcd9d707cd39bca346",
         x86_64_linux: "b01685d1deb9829d1e194075e21810a975eb6e9c1f1522174f24447cfcd78a1c"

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
