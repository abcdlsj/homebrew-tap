# typed: strict
# frozen_string_literal: true

cask "sumi" do
  version "6.9.0"

  on_arm do
    sha256 "3e2672841766a7350ee01eebeb8a5a8f7787ac7322ac9d6ae8175e70641edf22"

    url "https://github.com/abcdlsj/sumi/releases/download/v#{version}/Sumi-#{version}-aarch64-apple-darwin.app.zip"
  end
  on_intel do
    sha256 "bcda24480d9e1519dcc10f229d2af1f130732314a3b37e07bf4a0a98e58fb4d4"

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
