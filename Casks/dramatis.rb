cask "dramatis" do
  version "1.0.0"
  sha256 "b90a871b4a07f91b1c9a54a132b4681d0542a536b6d38424743e43556059992a"

  url "https://github.com/maralski/dramatis/releases/download/v#{version}/Dramatis-#{version}-arm64.dmg"
  name "Dramatis"
  desc "Gives every coding agent its own voice"
  homepage "https://github.com/maralski/dramatis"

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Dramatis.app"
  binary "#{appdir}/Dramatis.app/Contents/MacOS/dramatis"

  uninstall quit: "io.github.maralski.dramatis.menu"

  zap trash: "~/Library/Application Support/Dramatis"

  caveats <<~EOS
    The voice model is downloaded separately (3 GB):
      brew install hf
      hf download inclusionAI/Ming-3.0-tts-0.5B

    Then open Dramatis and choose "Connect an Agent" in its menu.
  EOS
end
