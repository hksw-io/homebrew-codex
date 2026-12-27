cask "codex" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "apple-darwin", linux: "unknown-linux-musl"

  version "0.181.0-alpha.27"
  sha256 arm:          "74bfae9451223ddd005df989f95ac64e0971290a41566817e1dd3c34f6b91e16",
         intel:        "25dbfb2da6cfe17b12f16745c428607d91903b99304f69effe854e8f8dc67dc0",
         arm64_linux:  "74034332dd88e7f2195d52aa10cc94713b777b5c1361ebbbf1492026b8e05a57",
         x86_64_linux: "b843bac84e3966b0334ef324f82282aed9b85107704cd736643b343bc7f9b384"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/openai/codex/releases/download/rust-v#{version}/codex-package-aarch64-apple-darwin.tar.gz"
    else
      url "https://github.com/openai/codex/releases/download/rust-v#{version}/codex-package-x86_64-apple-darwin.tar.gz"
    end
  elsif Hardware::CPU.arm?
    url "https://github.com/openai/codex/releases/download/rust-v#{version}/codex-package-aarch64-unknown-linux-musl.tar.gz"
  else
    url "https://github.com/openai/codex/releases/download/rust-v#{version}/codex-package-x86_64-unknown-linux-musl.tar.zst"
  end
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
