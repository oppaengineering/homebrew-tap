# Template rendered into oppaengineering/homebrew-tap on release tags.
cask "beam" do
  version "2.6.0"
  sha256 "92badbe7edc7ac5c8c959b514ad7749e25b636748cc2e589ed1ca469c2f867c8"

  url "https://downloads.beam.oppa.sh/v#{version}/Beam-v#{version}-macOS-universal.dmg"
  name "Beam"
  desc "Fast direct file transfer and real-time folder sync across devices"
  homepage "https://beam.oppa.sh"

  livecheck do
    url "https://downloads.beam.oppa.sh/latest/manifest.json"
    strategy :json do |json|
      json["version"]
    end
  end

  depends_on macos: ">= :ventura"

  app "Beam.app"
  binary "#{appdir}/Beam.app/Contents/MacOS/beam"

  zap trash: [
    "~/Library/Application Support/com.oppaengineering.beam",
    "~/Library/Caches/com.oppaengineering.beam",
    "~/Library/Preferences/com.oppaengineering.beam.plist",
    "~/Library/Saved Application State/com.oppaengineering.beam.savedState",
  ]
end
