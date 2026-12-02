# typed: strict
# frozen_string_literal: true

cask "sumi" do
  version "6.2.0"

  on_arm do
    sha256 "5f5dc7867eeb79c70087870d7127496d19ae3bb90acc2a5219a41132c0b585f0"

    url "https://github.com/abcdlsj/sumi/releases/download/v#{version}/Sumi-#{version}-aarch64-apple-darwin.app.zip"
  end
  on_intel do
    sha256 "ba00e0674e52bc4da4c45634991c4b626b1670eb0d5d20bc6a1c6e1ad8b5fc58"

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
