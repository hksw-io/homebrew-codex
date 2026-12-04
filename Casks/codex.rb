cask "codex" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "apple-darwin", linux: "unknown-linux-musl"

  version "0.176.0-alpha.5"
  sha256 arm:          "432e3a9483c63d7849742f93d7f16533a511ab48bbedb70da7a53289d61b0cac",
         intel:        "de761c47b5a150bac91e16c68eba3d9769a5bc966bd0823779741ecc903f5ce6",
         arm64_linux:  "c624b76e6931d256171c5452f4a9520fd5f59a75a975a3e43afe6782dfaa733c",
         x86_64_linux: "f943fc3915fbbfbb3a3ee5740575493c9cae4b2881209855f5f0aaa526552d41"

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
