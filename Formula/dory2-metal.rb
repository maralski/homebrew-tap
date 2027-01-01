class Dory2Metal < Formula
  desc "Run NVIDIA Nemotron-Labs Dory2.0-4B on the GPU of Apple silicon Macs"
  homepage "https://github.com/maralski/dory2-metal"
  url "https://github.com/maralski/dory2-metal/releases/download/v0.4.0/dory2-metal-0.4.0-macos-arm64.zip"
  version "0.4.0" # Homebrew before 6.0.14 takes the 64 of "arm64" for the version
  sha256 "fd9661346d7c4632ce68df4ab80399830eeeadd24dc5b328b59134127f28aa88"
  license "Apache-2.0"
  version_scheme 1 # so that this counts as newer than the "64" that such a Homebrew installed

  depends_on arch: :arm64
  depends_on macos: :sonoma

  def install
    bin.install "dory"
  end

  service do
    run [opt_bin/"dory", "serve"]
    keep_alive crashed: true
    log_path var/"log/dory2-metal.log"
    error_log_path var/"log/dory2-metal.log"
  end

  def caveats
    <<~EOS
      The model is downloaded separately (8.2 GB, of which 4 GB stay):
        dory pull
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/dory --version")
  end
end
