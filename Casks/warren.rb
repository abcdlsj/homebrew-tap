# typed: strict
# frozen_string_literal: true

cask "warren" do
  version "0.47.0"
  sha256 "35a6ccb584c75b758e15c2c979f808240278fe0b09d4c41f2e06aa0ef701e469"

  url "https://github.com/warren-ai-labs/warren/releases/download/v#{version}/Warren-#{version}.dmg"
  name "Warren"
  desc "Workbench that stays running on your machine, reachable from any client"
  homepage "https://github.com/warren-ai-labs/warren"

  # The published dmg only carries an arm64 slice.
  depends_on arch: :arm64
  depends_on macos: :ventura

  app "Warren.app"

  zap trash: [
    "~/.warren",
    "~/Library/Caches/com.abcdlsj.warren",
    "~/Library/HTTPStorages/com.abcdlsj.warren",
    "~/Library/Preferences/com.abcdlsj.warren.plist",
    "~/Library/Saved Application State/com.abcdlsj.warren.savedState",
  ]
end
