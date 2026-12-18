cask "onetap-save" do
  arch arm: "arm64", intel: "x64"

  version "1.0.0"
  sha256 arm:   "384e2394f8d7cf0c21777c834ba177c61be04b95b75c2fa5cb33587ff89e2d87",
         intel: "5dcb477232a9a6e2c66f24567ee17dec8218aa71a165f6c590376221880db759"

  url "https://github.com/onetapsave/onetapsave/releases/download/v#{version}-desktop/OneTap-Save-#{version}-#{arch}.dmg",
      verified: "github.com/onetapsave/onetapsave/"
  name "OneTap Save"
  desc "Local-first video (MP4/M3U8/DASH), e-commerce SKU ZIP & web media saver"
  homepage "https://onetapsave.com/desktop/"

  livecheck do
    url :url
    regex(/^v?(\d+(?:\.\d+)+)-desktop$/i)
  end

  app "OneTap Save.app"

  zap trash: [
    "~/Library/Application Support/OneTap Save",
    "~/Library/Application Support/onetap-save-desktop",
    "~/Library/Caches/com.onetapsave.desktop",
    "~/Library/Preferences/com.onetapsave.desktop.plist",
    "~/Library/Saved Application State/com.onetapsave.desktop.savedState",
  ]
end
