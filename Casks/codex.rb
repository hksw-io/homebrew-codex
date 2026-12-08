cask "codex" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "apple-darwin", linux: "unknown-linux-musl"

  version "0.176.0-alpha.38"
  sha256 arm:          "26acf52dfff4200dcb0f19fd2c02735b394d8bb5ec82d8a826fbf4c4596a4b0e",
         intel:        "6d8bbef7f731c9a8f7bcdd78046cfeee865ceeeee881a00fe4d8791253853ff4",
         arm64_linux:  "aefb78ec69f518eb045a36c0db29124c91fa43f4da25638d102814ea0c4cd0bf",
         x86_64_linux: "c09bb82586c59109ffba5086135101a1ecf566fb2a0339506e2c1fbb5571362f"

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
