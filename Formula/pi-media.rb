class PiMedia < Formula
  desc "Discover movies and TV, manage a library and track aria2 jobs in Pi"
  homepage "https://github.com/maralski/pi-media"
  url "https://github.com/maralski/pi-media/releases/download/v0.4.0/pi-media-0.4.0-macos-arm64.zip"
  version "0.4.0"
  sha256 "5bf19eb8178974000f829f455a322d274f5804cf4be46f55679113f3945cd0f0"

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
