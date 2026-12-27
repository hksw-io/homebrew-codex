cask "codex" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "apple-darwin", linux: "unknown-linux-musl"

  version "0.181.0-alpha.29"
  sha256 arm:          "ac4a1a2effd03385ff46913e24706d01d3f5984142358cde49a4a6054a9c4629",
         intel:        "ef42df7989d3ab046fe5939327cb700911fb0790d6771ed44b4e6a7c70e74d47",
         arm64_linux:  "c1387948f9fbc4f451ee342eccdce9254d17b34e6b27638557072bba113b3507",
         x86_64_linux: "bccc4dbc1a2e3d14c85eca679fc503c511d74e566ca20e6ee028313463594f06"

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
