cask "submix" do
  version "0.6.0-beta.1,15"
  sha256 "081a24265f98fa94f44479230a8f171165da96880dbe54ab149199f4845f6e2b"

  url "https://github.com/tirthdhedhi/submix/releases/download/v#{version.csv.first}/Submix-0.6.0-#{version.csv.second}.dmg"
  name "Submix"
  desc "Per-app audio mixer with EQ and multi-output routing"
  homepage "https://github.com/tirthdhedhi/submix"

  depends_on arch: :arm64
  depends_on macos: ">= :sequoia"

  app "Submix.app"

  caveats <<~EOS
    This beta is ad-hoc signed and is not notarized by Apple.
    macOS may block first launch. If you trust the download, use the
    per-app Open Anyway option in System Settings > Privacy & Security.
    Media-key control optionally requires Accessibility permission.
  EOS
end
