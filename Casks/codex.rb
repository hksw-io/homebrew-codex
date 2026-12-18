cask "codex" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "apple-darwin", linux: "unknown-linux-musl"

  version "0.180.0-alpha.7"
  sha256 arm:          "4d0f2b790c48796af1cdbf8732365a85b37682760481d7b158903058ad08015b",
         intel:        "b3a0702894507acf6e88ae22e09515d0bb61fe7bf0891e98fc03acd16a1eaf52",
         arm64_linux:  "5265fd8f901e0632e4ad6604c261cfb0c4587d7c4f6e4aa55faa498e3015edc8",
         x86_64_linux: "6b30f2829b55dd04c40eedc052596da635a1aa084dac884f8b6dabebfd3f3b22"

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
