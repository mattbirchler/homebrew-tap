class Quicksubs < Formula
  desc "Transcribe audio and video files with Apple SpeechAnalyzer, Whisper, Parakeet, or Cohere"
  homepage "https://github.com/mattbirchler/quicksubs"
  url "https://github.com/mattbirchler/quicksubs/releases/download/v1.9.0/quicksubs-1.9.0.zip"
  sha256 "cdc0d2445171afdfc95680d0e6d2116531ab0490e3ec627e1cecc447c984d8f9"
  version "1.9.0"

  depends_on macos: :tahoe

  def install
    bin.install "quicksubs"
  end

  test do
    assert_match "Transcribe audio", shell_output("#{bin}/quicksubs --help")
  end
end
