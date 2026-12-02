cask "codex" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "apple-darwin", linux: "unknown-linux-musl"

  version "0.175.0-alpha.1"
  sha256 arm:          "3453f3d5449b5cc0e3d703fff51e2d4e396b53ee6dc831404e34a229ff15c2aa",
         intel:        "ee7413fb8a2b10e5ffa8ad70c3eaa19ba40ed18cd434fcb1a2004485bbab5832",
         arm64_linux:  "bd35a8c0d515b61d0032459c5a15235ee4efdcfdacf86869ab698bef4a9411f3",
         x86_64_linux: "904f523050b5f54be513d9a2729a009baec540ec5e15de690b737bd814320079"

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
