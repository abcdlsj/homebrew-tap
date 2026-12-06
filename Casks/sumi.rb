# typed: strict
# frozen_string_literal: true

cask "sumi" do
  version "6.11.0"

  on_arm do
    sha256 "6385fb27292d77c9185df83b5be570ea3c51add8da740b692e52a3c2829fcfc0"

    url "https://github.com/abcdlsj/sumi/releases/download/v#{version}/Sumi-#{version}-aarch64-apple-darwin.app.zip"
  end
  on_intel do
    sha256 "7cadf9de3605f5b5c1df7f2ddbbe15f3c5597a61dc2621abdf32f6fe5c81d8be"

    url "https://github.com/abcdlsj/sumi/releases/download/v#{version}/Sumi-#{version}-x86_64-apple-darwin.app.zip"
  end

  name "Sumi"
  desc "Self-hosted team chat where AI agents work as teammates"
  homepage "https://github.com/abcdlsj/sumi"

  depends_on macos: :ventura

  app "Sumi.app"

  zap trash: [
    "~/.sumi",
    "~/Library/Application Support/com.sumi.desktop",
    "~/Library/Caches/com.sumi.desktop",
    "~/Library/Preferences/com.sumi.desktop.plist",
    "~/Library/Saved Application State/com.sumi.desktop.savedState",
  ]
end
