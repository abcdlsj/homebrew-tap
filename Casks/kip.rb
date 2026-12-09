# typed: strict
# frozen_string_literal: true

cask "kip" do
  version "0.2.25"

  on_arm do
    sha256 "463514d8e134c7578d0aee7ff5ffce23bdd96cf00bd55bab21fb82068622ede8"

    url "https://github.com/abcdlsj/kip/releases/download/v#{version}/stable-macos-arm64-Kip.dmg"
  end
  on_intel do
    sha256 "41133f624bd2f44c20d889085bb3b58d0fc445f1da2c6b02b5fa8b87e60b622b"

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
