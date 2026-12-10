cask "codex" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "apple-darwin", linux: "unknown-linux-musl"

  version "0.177.0-alpha.5"
  sha256 arm:          "b18038d6bc96c33f9f022e6ddbb5f608537015da44605b6731e451db4ffab5c1",
         intel:        "4bd60e4240b28fa50a70c8dc0933f8c4e3809fa800e76269933336befe57b292",
         arm64_linux:  "780aec388c43fa72969f46b279142a7c9bf00d20c3f441b078d92bea7bf0b496",
         x86_64_linux: "d62f3acfb583adc50d009eb7efe5dbe8c968b9f345d52b51ed5ebbdf44319a74"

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
