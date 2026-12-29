class Dramatis < Formula
  desc "Gives every coding agent its own voice, made on Apple silicon Macs"
  homepage "https://github.com/maralski/dramatis"
  url "https://github.com/maralski/dramatis/releases/download/v0.2.0/dramatis-0.2.0-macos-arm64.zip"
  sha256 "9354a9d534459e44eb8732d741fe4ed04cbbd4527869cb5805df3b6d817905f1"
  license "Apache-2.0"

  depends_on arch: :arm64
  depends_on macos: :sonoma

  def install
    bin.install "dramatis"
  end

  def caveats
    <<~EOS
      The voice model is downloaded separately (3 GB):
        brew install hf
        hf download inclusionAI/Ming-3.0-tts-0.5B

      Then start it, and connect your agents with the settings it prints:
        dramatis serve
        dramatis hooks
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/dramatis --version")
    assert_match "notify", shell_output("#{bin}/dramatis hooks")
  end
end
