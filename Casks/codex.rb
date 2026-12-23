cask "codex" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "apple-darwin", linux: "unknown-linux-musl"

  version "0.181.0-alpha.10"
  sha256 arm:          "f59f2dba823715cd30acca270c3dbc4e75ed2f3a296e4eeb0ebc27d7f4bd5ae3",
         intel:        "669b487d39feaf133f4680085bc23ec725280562470f748e7fa040d35660dc73",
         arm64_linux:  "f4f689f3d30b7723a93fb17b014039bb52d1cf6f6db8231bc1083fff468418db",
         x86_64_linux: "3fea6e3842755a2249ce5eb34e7d61752e2020ba926c696315e6c7b64ffc1dd8"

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
