# Template rendered into oppaengineering/homebrew-tap on release tags.
cask "beam" do
  version "2.6.1"
  sha256 "8622ce9004a6d8b9335e67b29f42197a001a2c23fe4d9fa95151af7c071c0104"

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
