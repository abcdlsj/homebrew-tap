# typed: strict
# frozen_string_literal: true

cask "vane" do
  arch arm: "arm64", intel: "x64"

  version "0.1.0"
  sha256 arm:   "31af0237d76cfdc9e061ea60760084f80d48cb6f79439930276a98416aa45a18",
         intel: "60b250e876760a2cda43dc0ecf02743f8296fbb46649b8d36f76da622f64a93b"

  url "https://github.com/abcdlsj/vane/releases/download/v#{version}/Vane_v#{version}_macos_#{arch}.dmg"
  name "Vane"
  desc "Calm, observable network routing console powered by sing-box"
  homepage "https://github.com/abcdlsj/vane"

  depends_on macos: :ventura

  app "Vane.app"

  zap trash: [
    "~/Library/Application Support/vane",
    "~/Library/Caches/Vane",
    "~/Library/HTTPStorages/com.abcdlsj.vane",
    "~/Library/Preferences/com.abcdlsj.vane.plist",
    "~/Library/Saved Application State/com.abcdlsj.vane.savedState",
    "~/Library/WebKit/com.abcdlsj.vane",
  ]
end
