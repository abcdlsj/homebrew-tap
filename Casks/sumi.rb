# typed: strict
# frozen_string_literal: true

cask "sumi" do
  version "6.2.1"

  on_arm do
    sha256 "b34c6daa7224955b6908762e4f0307a0671d415d1fbbe3617baf379f521d09d8"

    url "https://github.com/abcdlsj/sumi/releases/download/v#{version}/Sumi-#{version}-aarch64-apple-darwin.app.zip"
  end
  on_intel do
    sha256 "05969adc5fd0a876437ed56aa38de4aa84d5e710197364778a3ab8cecf808ac6"

    url "https://github.com/abcdlsj/sumi/releases/download/v#{version}/Sumi-#{version}-x86_64-apple-darwin.app.zip"
  end

  name "Sumi"
  desc "Self-hosted team chat where AI agents work as teammates"
  homepage "https://github.com/abcdlsj/sumi"

  depends_on :macos

  app "Sumi.app"

  zap trash: [
    "~/.sumi",
    "~/Library/Application Support/com.sumi.desktop",
    "~/Library/Caches/com.sumi.desktop",
    "~/Library/Preferences/com.sumi.desktop.plist",
    "~/Library/Saved Application State/com.sumi.desktop.savedState",
  ]
end
