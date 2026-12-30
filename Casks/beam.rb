cask "beam" do
  version "2.3.0"
  sha256 "74f2cc99f3822dcd428a70f5951cb47c74ecaa1ed43ca4a36bd9f1dbab74baa9"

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

  zap trash: [
    "~/Library/Application Support/com.oppaengineering.beam",
    "~/Library/Caches/com.oppaengineering.beam",
    "~/Library/Preferences/com.oppaengineering.beam.plist",
    "~/Library/Saved Application State/com.oppaengineering.beam.savedState",
  ]
end
