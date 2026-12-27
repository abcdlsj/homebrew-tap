# typed: strict
# frozen_string_literal: true

cask "warren" do
  version "0.48.0"
  sha256 "da16dc61dc7593387372ce633d37887e2cb176e0a148e916a89e7498daf3f218"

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
