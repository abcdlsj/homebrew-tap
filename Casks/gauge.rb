# typed: strict
# frozen_string_literal: true

cask "gauge" do
  version "0.9.7"
  sha256 "b11403ef51e79fff322a56008e659bb437975048150a947fe712a07fcac29543"

  url "https://github.com/abcdlsj/gauge/releases/download/v#{version}/Gauge-#{version}-macos-universal.dmg"
  name "Gauge"
  desc "Menu bar dashboard for Gemini and Google Cloud quota and spend"
  homepage "https://github.com/abcdlsj/gauge"

  depends_on macos: :ventura

  app "Gauge.app"

  zap trash: [
    "~/Library/Application Support/Gauge",
    "~/Library/Caches/Gauge",
    "~/Library/Preferences/com.abcdlsj.gauge.plist",
    "~/Library/Saved Application State/com.abcdlsj.gauge.savedState",
  ]
end
