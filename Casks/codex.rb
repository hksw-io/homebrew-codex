cask "codex" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "apple-darwin", linux: "unknown-linux-musl"

  version "0.176.0-alpha.36"
  sha256 arm:          "76d2520d68e0f3f1ac4ff43cb5594f3049a96c17f6ebdfef73affd0100569d86",
         intel:        "2681a689fb157b052103316776ddeca9d9cc08e2d3ea0297b498045de38dd3ab",
         arm64_linux:  "9884b83a00eedc48f6df8fad449e4bb8b2db09ac8bfcde870171327828a15da1",
         x86_64_linux: "6f560db0e3e74e6fbd32cdfb9cd83ead547cba5b634c7e57fc75066eea788706"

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
