# typed: strict
# frozen_string_literal: true

cask "warren" do
  version "0.46.1"
  sha256 "b03f99a51a9b050ae6a1bba9d9000ac9db9c44112176adde204bebbbd6ea5400"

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
