cask "codex" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "apple-darwin", linux: "unknown-linux-musl"

  version "0.181.0-alpha.24"
  sha256 arm:          "6aa097e00a0a6c8de40c56873f348c82c1348c8179e2289560a9f69b7bd608d8",
         intel:        "ce2533ad17dcadef0c2e7aef29b60eadc8c1076c76c8f47b7ee61d410888965d",
         arm64_linux:  "ffe5488c8a2b208bc36b06c5230ffc6404e39d25ee3765ddd1aef0ef004ac618",
         x86_64_linux: "c505fb6fbd5f8305e5bc9834a878f4cfa96fed5f38224398e56f8e5976fcd57b"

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
