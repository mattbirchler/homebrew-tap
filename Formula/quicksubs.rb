class Quicksubs < Formula
  desc "Transcribe audio and video files with Apple SpeechAnalyzer, Whisper, Parakeet, or Cohere"
  homepage "https://github.com/mattbirchler/quicksubs"
  url "https://github.com/mattbirchler/quicksubs/releases/download/v1.9.2/quicksubs-1.9.2.zip"
  sha256 "45f5044be757770cd633ed35766852b32891f4b17f220eead07c11bdea8297f4"
  version "1.9.2"

  depends_on macos: :tahoe

  def install
    bin.install "quicksubs"
  end

  test do
    assert_match "Transcribe audio", shell_output("#{bin}/quicksubs --help")
  end
end
