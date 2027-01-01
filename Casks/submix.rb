cask "submix" do
  version "0.6.0-beta.3,17"
  sha256 "7cca09def2c29e7d6df14642bec994aadb79083dd2a1dd99991d1bf112e25bc5"

  url "https://github.com/tirthdhedhi/submix/releases/download/v#{version.csv.first}/Submix-0.6.0-#{version.csv.second}.dmg"
  name "Submix"
  desc "Per-app audio mixer with EQ and multi-output routing"
  homepage "https://github.com/tirthdhedhi/submix"

  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "Submix.app"

  caveats <<~EOS
    This beta is ad-hoc signed and is not notarized by Apple.
    macOS may block first launch. If you trust the download, use the
    per-app Open Anyway option in System Settings > Privacy & Security.
    Media-key control optionally requires Accessibility permission.
  EOS
end
