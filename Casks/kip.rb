# typed: strict
# frozen_string_literal: true

cask "kip" do
  version "0.3.1"

  on_arm do
    sha256 "0f29667ede7cab5232772e7470fc2d9eb1b190603a7c991e55bf46938209baae"

    url "https://github.com/abcdlsj/kip/releases/download/v#{version}/stable-macos-arm64-Kip.dmg"
  end
  on_intel do
    sha256 "64881721a55b9f3cbd8a0b44c37c856a7a7116de57dd0b8527e9f300550f9c37"

    url "https://github.com/abcdlsj/kip/releases/download/v#{version}/stable-macos-x64-Kip.dmg"
  end

  name "Kip"
  desc "Quiet, cross-platform desktop coding agent built with Electrobun and Pi"
  homepage "https://github.com/abcdlsj/kip"

  depends_on macos: :monterey

  app "Kip.app"

  zap trash: [
    "~/Library/Application Support/ai.kip.desktop",
    "~/Library/Caches/ai.kip.desktop",
    "~/Library/Preferences/ai.kip.desktop.plist",
  ]
end
