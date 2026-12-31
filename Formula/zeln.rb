# Template rendered into oppaengineering/homebrew-tap on release tags.
class Zeln < Formula
  desc "Fast direct file transfer and real-time folder sync across devices"
  homepage "https://zeln.org"
  url "https://downloads.zeln.oppa.sh/v3.0.1/Zeln-v3.0.1-Linux-x86_64.tar.gz"
  version "3.0.1"
  sha256 "3b68b239e01a7574109ae8a5f9b3af71907455cd47f2d5b10fd76b905f36f301"
  license :cannot_represent

  depends_on :linux

  livecheck do
    url "https://downloads.zeln.oppa.sh/latest/manifest.json"
    strategy :json do |json|
      json["version"]
    end
  end

  def install
    bin.install "zeln"
    (share/"icons/hicolor/512x512/apps").install "assets/icon-1024.png" => "zeln.png" if File.exist?("assets/icon-1024.png")
    (share/"applications").install "zeln.desktop" if File.exist?("zeln.desktop")
  end

  def caveats
    <<~EOS
      On macOS, install the desktop application cask instead:
        brew install --cask oppaengineering/tap/zeln
    EOS
  end

  test do
    sample = testpath/"sample.txt"
    sample.write("zeln")
    output = shell_output("#{bin}/zeln --blake3 #{sample}").strip
    assert_match(/\A[0-9a-f]{64}  sample\.txt\z/, output)
  end
end
