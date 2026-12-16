cask "codex" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "apple-darwin", linux: "unknown-linux-musl"

  version "0.180.0-alpha.2"
  sha256 arm:          "7c84622bcf6852f1014b659173bffd311bc171809e540a9386388f7af8e2776c",
         intel:        "ec2a818faa6f0428aeb06b28eb7a416e354e17750b376ccbcdced42ef5ee2d18",
         arm64_linux:  "00ded873f2ad27406f7d4db057cdf600ebca54e1c67a6f6d6cbf327cce5e6a2e",
         x86_64_linux: "9ba5d9e2eba809820bf5501bbbf9739a12154c9ed4124ef0a35e930a100ff3f5"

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
