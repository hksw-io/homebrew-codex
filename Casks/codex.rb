cask "codex" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "apple-darwin", linux: "unknown-linux-musl"

  version "0.181.0-alpha.25"
  sha256 arm:          "ec480664664e7c6a56d5d75bb0489a5d8b2905d0d18f414bfff059e2ba1756ba",
         intel:        "2885ac4e9f0b0603bfd1c92a05e996b106e0e2d76bbe6a73fa169920e19fb4f9",
         arm64_linux:  "a5333959f7dd5c9cf74d1c35a384f99d466f97abae9893bf0fe23c2bf00d3af2",
         x86_64_linux: "eb8d70e61a28bed8d8c135a6a8cafb5e5b84683987aa434c733e82c17c6954fe"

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
