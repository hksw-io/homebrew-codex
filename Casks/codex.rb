cask "codex" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "apple-darwin", linux: "unknown-linux-musl"

  version "0.181.0-alpha.28"
  sha256 arm:          "ad960e5ee7a4442657e88263107d11734e404ee16adeeb9fc5506e22f1eafd7c",
         intel:        "0f1390ab8f115648da26a1084f09b8504e53ca29dc3626a640c4c091b962d81b",
         arm64_linux:  "9012e36f61142940e20cd9b80363eb319b47deea4777f3c74f0af502e83a1ce3",
         x86_64_linux: "5cfef39f41b4758ab31c1af6334da703e843388067611cea129256dce0d795a3"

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
