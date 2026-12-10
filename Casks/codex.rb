cask "codex" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "apple-darwin", linux: "unknown-linux-musl"

  version "0.177.0-alpha.4"
  sha256 arm:          "5ccd870793bc759b8831ce7beb3754e1c17429a9cb8e960e6aa34748355844d1",
         intel:        "30c2f2d2846adec65b97fe2a37b2004e29b0479872f9797a129f721358150628",
         arm64_linux:  "2188a62cba8e7b4d8afc1b70197259dd1d21f73dde9b130e20df072609299a77",
         x86_64_linux: "da3fd85fe7dfee3732a203ea0d59d32a584e0844179191e378dc275443d6de4d"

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
