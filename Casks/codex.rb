cask "codex" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "apple-darwin", linux: "unknown-linux-musl"

  version "0.175.0-alpha.14"
  sha256 arm:          "7ef1d5912ffe4fa5684cd2b080fed1ebea6bec83ed218e2b0d0385667c1e2350",
         intel:        "d449f6011f76f8aa916575dfaa916694f991c6f840087332cc7b70022d32a942",
         arm64_linux:  "11b831a6d9aa2f2f2ca2d9b346be6499045c98d493cd9b7f0ca4b330a818fc76",
         x86_64_linux: "be322bee71567bf7c4003d20589ec110dd9d626a92e836a780916f8be17d5806"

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
