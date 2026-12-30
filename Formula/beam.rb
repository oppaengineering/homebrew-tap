class Beam < Formula
  desc "Fast direct file transfer and real-time folder sync across devices"
  homepage "https://beam.oppa.sh"
  url "https://downloads.beam.oppa.sh/v2.3.0/Beam-v2.3.0-Linux-x86_64.tar.gz"
  version "2.3.0"
  sha256 "8e630ad030d1dc3a6e6df50029bf9f5487c5bb5cff52a5de79c0f906f15ee8c0"
  license :cannot_represent

  depends_on :linux

  livecheck do
    url "https://downloads.beam.oppa.sh/latest/manifest.json"
    strategy :json do |json|
      json["version"]
    end
  end

  def install
    bin.install "beam"
    (share/"icons/hicolor/512x512/apps").install "assets/icon-1024.png" => "beam.png" if File.exist?("assets/icon-1024.png")
    (share/"applications").install "beam.desktop" if File.exist?("beam.desktop")
  end

  def caveats
    <<~EOS
      On macOS, install the desktop application cask instead:
        brew install --cask oppaengineering/tap/beam
    EOS
  end

  test do
    sample = testpath/"sample.txt"
    sample.write("beam")
    output = shell_output("#{bin}/beam --blake3 #{sample}").strip
    assert_match(/\A[0-9a-f]{64}  sample\.txt\z/, output)
  end
end
