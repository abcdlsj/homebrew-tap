# typed: strict
# frozen_string_literal: true

cask "kip" do
  version "0.2.23"

  on_arm do
    sha256 "2a6cd297c21e69f5c09f544e2b0bfaa4d3540dd7d2f6e88ffd69e43456113eb8"

    url "https://github.com/abcdlsj/kip/releases/download/v#{version}/stable-macos-arm64-Kip.dmg"
  end
  on_intel do
    sha256 "01ec1a49bcf9bb2b296983a50261eb72bd25a6771181f82978bb4834626826bf"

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
