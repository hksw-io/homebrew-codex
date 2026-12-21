cask "codex" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "apple-darwin", linux: "unknown-linux-musl"

  version "0.180.0-alpha.18"
  sha256 arm:          "43771b8943e3e92891fb528fcb9865f449a0b9058e65c0f10cada033c5a7e36b",
         intel:        "c2a0f295dd953ea1268669131e6d3a5f88c449b15100e48f2b1f44e16ae7ac1d",
         arm64_linux:  "e8998a14d490e453baad86f99f3a7927286642f6b947399b2f9507069a41dc3e",
         x86_64_linux: "647408c7ca4811dd97f363f07eebf2ffeba4ab002cbddf28d89bf2ec06721b68"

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
