cask "beam" do
  version "2.5.0"
  sha256 "a81574bcd5233c92507459f4feb3d594bd879cc57ab3f6827a7057dc3067ffba"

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
