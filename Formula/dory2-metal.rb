class Dory2Metal < Formula
  desc "Run NVIDIA Nemotron-Labs Dory2.0-4B on the GPU of Apple silicon Macs"
  homepage "https://github.com/maralski/dory2-metal"
  url "https://github.com/maralski/dory2-metal/releases/download/v0.1.8/dory2-metal-0.1.8-macos-arm64.zip"
  sha256 "582ddde225bae5fabe830915768f890c4496db1f1d08bfdcd4f589a4942c5a6d"
  license "Apache-2.0"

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
