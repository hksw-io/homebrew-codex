cask "codex" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "apple-darwin", linux: "unknown-linux-musl"

  version "0.175.0-alpha.6"
  sha256 arm:          "f330d721a2665b98802c16e82a88d95353c0cffe5a867ca2b8270f26162c9728",
         intel:        "8dc0bfa44c5ba49cd9d5f951f5cdcb51089d83d8873b9c0c5e169bb432aac170",
         arm64_linux:  "8b4ab09f7ed8ceadb88411dfeff9a6e9419cd95b781542eef15077956196b7ec",
         x86_64_linux: "bdce87f0a4b65bc6278b954c0c4ba6d762156f45e78b5512f7e768cb83920997"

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
