class Quicksubs < Formula
  desc "Transcribe audio and video files with Apple SpeechAnalyzer, Whisper, Parakeet, or Cohere"
  homepage "https://github.com/mattbirchler/quicksubs"
  url "https://github.com/mattbirchler/quicksubs/releases/download/v1.8.0/quicksubs-1.8.0.zip"
  sha256 "65aede3ae6acf1d021df75ce57ae27246be421caa0b653c4d9731aa2b255fe89"
  version "1.8.0"

  depends_on macos: :tahoe

  def install
    bin.install "quicksubs"
  end

  test do
    assert_match "Transcribe audio", shell_output("#{bin}/quicksubs --help")
  end
end
