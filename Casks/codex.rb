cask "codex" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "apple-darwin", linux: "unknown-linux-musl"

  version "0.176.0-alpha.17"
  sha256 arm:          "d22acaaa353e225e7cfa34952a0bfe378f004b13aae44409a915886f6a2785bd",
         intel:        "7fb17bbb0c58d9087203b8ac00e797b2586643cd9e19ff43e48c572d79165954",
         arm64_linux:  "252c07351bd1db999f412c71be9f62631e6a70922bd25a99bcd9a1a115ca55cd",
         x86_64_linux: "f16a22daab175537111d4f9e7721a677c1b169fc7f4d2d77b5e91cc66c076d0c"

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
