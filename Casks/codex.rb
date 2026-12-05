cask "codex" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "apple-darwin", linux: "unknown-linux-musl"

  version "0.176.0-alpha.20"
  sha256 arm:          "c9c70f9ab9bf526226f5f95c6bacaba4e3edcaa6dd6887ea120602a4aff30bed",
         intel:        "dc1a534f3adb4299832648e5ca21119a25cafdd6bdecbed67cfb35bd8bf45092",
         arm64_linux:  "18fc62ea537bf3df341e081b8269071b8fe364ca4b8873cc42297f6534f7882d",
         x86_64_linux: "b51c0278dbe941a1ab4688d1f0f3c7f7ba3b55d1f46e687ba47cf41c7e2e6a1d"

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
