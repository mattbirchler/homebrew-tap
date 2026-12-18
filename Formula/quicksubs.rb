class Quicksubs < Formula
  desc "Transcribe audio and video files with Apple SpeechAnalyzer, Whisper, Parakeet, or Cohere"
  homepage "https://github.com/mattbirchler/quicksubs"
  url "https://github.com/mattbirchler/quicksubs/releases/download/v1.9.1/quicksubs-1.9.1.zip"
  sha256 "c15b3f0b3c62dc0d8a013e8cea0be98496c895ee823374def1100462378fe91c"
  version "1.9.1"

  depends_on macos: :tahoe

  def install
    bin.install "quicksubs"
  end

  test do
    assert_match "Transcribe audio", shell_output("#{bin}/quicksubs --help")
  end
end
