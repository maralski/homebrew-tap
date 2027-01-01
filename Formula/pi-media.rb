class PiMedia < Formula
  desc "Discover movies and TV, manage a library and track aria2 jobs in Pi"
  homepage "https://github.com/maralski/pi-media"
  url "https://github.com/maralski/pi-media/releases/download/v0.2.1/pi-media-0.2.1-macos-arm64.zip"
  version "0.2.1"
  sha256 "0d26f464eb139403fce1a67ec2925c9b689169384b50d098d7001946e480f639"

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
