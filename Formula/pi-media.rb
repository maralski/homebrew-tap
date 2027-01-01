class PiMedia < Formula
  desc "Discover movies and TV, manage a library and track aria2 jobs in Pi"
  homepage "https://github.com/maralski/pi-media"
  url "https://github.com/maralski/pi-media/releases/download/v0.2.2/pi-media-0.2.2-macos-arm64.zip"
  version "0.2.2"
  sha256 "65f538eb004fea9fbe2ed50c2c848c3526a2d822451d09370932d61507636d33"

  depends_on arch: :arm64
  depends_on macos: :sonoma

  def install
    bin.install "pi-media"
  end

  def caveats
    <<~EOS
      Run pi-media doctor to install missing Node.js, Pi, aria2 and Dory.
      If the Dory model is missing, run dory pull.
      Choose your folders on first launch or run pi-media setup.
      Read the manual with pi-media --man.
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pi-media --version")
    assert_match "PI-MEDIA(1)", shell_output("MANPAGER=cat #{bin}/pi-media --man")
  end
end
