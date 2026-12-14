# typed: strict
# frozen_string_literal: true

cask "kip" do
  version "0.2.26"

  on_arm do
    sha256 "f35190b126d4965b4aa0ec3d7f69e444b5b83ff9362537b83e95d107bc7e1850"

    url "https://github.com/abcdlsj/kip/releases/download/v#{version}/stable-macos-arm64-Kip.dmg"
  end
  on_intel do
    sha256 "3adcc59934b68c2143a0c628ebad779ae3d530814f61b85297dcac89b599aa59"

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
