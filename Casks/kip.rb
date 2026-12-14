# typed: strict
# frozen_string_literal: true

cask "kip" do
  version "0.3.0"

  on_arm do
    sha256 "65aa80d42a882aa52cbd486d9269b4f222721b727f9a61b53058c64fbb236e9c"

    url "https://github.com/abcdlsj/kip/releases/download/v#{version}/stable-macos-arm64-Kip.dmg"
  end
  on_intel do
    sha256 "618c587b38e0486ae6c09cbbe4e11358cbab177b1bcafa08ba2dfd8b4af5fad7"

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
