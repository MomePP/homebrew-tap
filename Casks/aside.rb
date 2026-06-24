cask "aside" do
  version "1.0.623.1"
  sha256 "518b73cc5c89a5346b3cd54d7d814e271d926de2d48369da2492cd82cc823a56"

  url "https://releases.aside.com/dev-updater/Aside-#{version}.dmg"
  name "Aside"
  desc "Browser that gets complex work done across your websites, accounts, and history"
  homepage "https://aside.com/"

  livecheck do
    url "https://aside.com/download"
    regex(/Aside[._-]v?(\d+(?:\.\d+)+)\.dmg/i)
  end

  depends_on macos: :monterey

  app "Aside.app"

  zap trash: [
    "~/Library/Application Support/Aside",
    "~/Library/Caches/at.studio.AsideBrowser",
    "~/Library/HTTPStorages/at.studio.AsideBrowser",
    "~/Library/Preferences/at.studio.AsideBrowser.plist",
    "~/Library/Saved Application State/at.studio.AsideBrowser.savedState",
  ]
end
