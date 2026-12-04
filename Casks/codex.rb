cask "codex" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "apple-darwin", linux: "unknown-linux-musl"

  version "0.176.0-alpha.11"
  sha256 arm:          "7f37b2bd212d5ef00094da93d6ff9138675235849ffe67c1bfdd8418fa02d294",
         intel:        "e7086aaba5c582687cbdec0a5f2289e11f31ff9c9d3373b3add0abbaee23d36f",
         arm64_linux:  "ec8e1b9c91d54e11119a5513d2f854e48e6fcfe7060eaacddcf77643def5fea3",
         x86_64_linux: "2f1b7a58eae80c2db9c8eb28b92691579b23a180f9b969ad2923ccadc5118899"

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
