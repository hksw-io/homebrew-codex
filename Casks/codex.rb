cask "codex" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "apple-darwin", linux: "unknown-linux-musl"

  version "0.174.0-alpha.17"
  sha256 arm:          "5381871347d2997f31c67137c697b97988ba6573061b85191138d9a5b97065ed",
         intel:        "162404424fa1509776c91a4570258d90b258cafdbc0473d3683e765f141ef356",
         arm64_linux:  "897bd5f461e8f763d1430825320903bb04fa892649cf290851e72e70b84a85e0",
         x86_64_linux: "d1234f54353004cfdb1538a6af2edeaa603f008b014c823dd8c204a89f41044b"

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
