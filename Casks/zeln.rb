# Template rendered into oppaengineering/homebrew-tap on release tags.
cask "zeln" do
  version "3.0.1"
  sha256 "a8410e33bdb7e0d6f5427904788e49cdbae631821037debca73f04f6d6f82d67"

  url "https://downloads.zeln.oppa.sh/v#{version}/Zeln-v#{version}-macOS-universal.dmg"
  name "Zeln"
  desc "Fast direct file transfer and real-time folder sync across devices"
  homepage "https://zeln.org"

  livecheck do
    url "https://downloads.zeln.oppa.sh/latest/manifest.json"
    strategy :json do |json|
      json["version"]
    end
  end

  depends_on macos: ">= :ventura"

  app "Zeln.app"
  binary "#{appdir}/Zeln.app/Contents/MacOS/zeln"

  zap trash: [
    "~/Library/Application Support/com.oppaengineering.zeln",
    "~/Library/Application Support/com.oppaengineering.beam",
    "~/Library/Caches/com.oppaengineering.zeln",
    "~/Library/Caches/com.oppaengineering.beam",
    "~/Library/Preferences/com.oppaengineering.zeln.plist",
    "~/Library/Preferences/com.oppaengineering.beam.plist",
    "~/Library/Saved Application State/com.oppaengineering.zeln.savedState",
    "~/Library/Saved Application State/com.oppaengineering.beam.savedState",
  ]
end
