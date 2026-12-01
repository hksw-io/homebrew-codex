cask "codex" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "apple-darwin", linux: "unknown-linux-musl"

  version "0.174.0-alpha.14"
  sha256 arm:          "2287aa3a74715b11bc2784b5c466cafe00d280a3c6c54b9ceb7995069d7f9f56",
         intel:        "b8023cb2ebf89c47307d54833cdb5f6ca8b28b720c03a8e5223c5b575b506780",
         arm64_linux:  "d1d22091044e46b9f6040186bc7bcf3fabeb2db97008da88914db96326b9fc5e",
         x86_64_linux: "a84d24f39430cb95eaf43c0f85be230df59ab2a7083abbd68cf6a984685b5dc4"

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
