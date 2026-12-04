# typed: strict
# frozen_string_literal: true

cask "quiet" do
  version "0.6.1"

  on_arm do
    sha256 "aa01a48db10b91ce374d2f920d3b446bb153f7c4072da28c910a771db506d829"
    url "https://github.com/abcdlsj/quiet/releases/download/v#{version}/Quiet_v#{version}_macos_arm64.dmg"
  end

  on_intel do
    sha256 "6c57e994fbb0753dbe04af9dbaf91b142298ee64498832b247e199f217e4877b"
    url "https://github.com/abcdlsj/quiet/releases/download/v#{version}/Quiet_v#{version}_macos_x64.dmg"
  end

  name "Quiet"
  desc "Local-first personal writing and knowledge system"
  homepage "https://github.com/abcdlsj/quiet"

  depends_on macos: :ventura

  app "Quiet.app"

  zap trash: [
    "~/Library/Application Support/app.quiet.desktop",
    "~/Library/Caches/app.quiet.desktop",
    "~/Library/Preferences/app.quiet.desktop.plist",
    "~/Library/Saved Application State/app.quiet.desktop.savedState",
  ]
end
