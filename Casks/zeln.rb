# Template rendered into oppaengineering/homebrew-tap on release tags.
cask "zeln" do
  version "3.0.0"
  sha256 "0e27fb9667957ab5c175d9cb59dafa717d88468a22315fbabc348c1dd67e577e"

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
