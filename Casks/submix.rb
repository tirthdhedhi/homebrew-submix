cask "submix" do
  version "0.6.0-beta.2,16"
  sha256 "7535b6ea5da557695d112622d13689625a6b4c2603c3022541e4a6d52ef97f03"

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
