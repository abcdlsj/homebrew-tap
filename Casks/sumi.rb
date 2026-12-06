# typed: strict
# frozen_string_literal: true

cask "sumi" do
  version "6.12.0"

  on_arm do
    sha256 "0cbb6f9c26c451806c4e30390a925b0d9f5d7e9e332f026e89050a9d9ea7bb58"

    url "https://github.com/abcdlsj/sumi/releases/download/v#{version}/Sumi-#{version}-aarch64-apple-darwin.app.zip"
  end
  on_intel do
    sha256 "a4f28b684d7e9bda46b9c0fc74485b832471574181e2a2703b88130a6690725f"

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
