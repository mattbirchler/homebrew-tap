class Quicksubs < Formula
  desc "Transcribe audio and video files with Apple SpeechAnalyzer, Whisper, Parakeet, or Cohere"
  homepage "https://github.com/mattbirchler/quicksubs"
  url "https://github.com/mattbirchler/quicksubs/releases/download/v1.9.3/quicksubs-1.9.3.zip"
  sha256 "b1b2951f7b4a8eed97ad8d5c213531b29884f2b8d4ba02371257c8edd02f5205"
  version "1.9.3"

  depends_on macos: :tahoe

  def install
    bin.install "quicksubs"
  end

  test do
    assert_match "Transcribe audio", shell_output("#{bin}/quicksubs --help")
  end
end
