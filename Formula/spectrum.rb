class Spectrum < Formula
  desc "Render pitch-labelled spectrograms from audio files"
  homepage "https://github.com/Humgic/musical-spectrum"
  url "https://github.com/Humgic/musical-spectrum/releases/download/v3.2.0/musical-spectrum-3.2.0.tar.gz"
  sha256 "b6ee465b70bf703fab0b1e2e8bf921a17e5aaa24e9b7f2847a5bfe4f5639be76"
  license "MIT"
  head "https://github.com/Humgic/musical-spectrum.git", branch: "main"

  depends_on "cmake" => :build
  depends_on "fftw"
  depends_on "libpng"
  depends_on "libsndfile"

  def install
    system "cmake", "-S", ".", "-B", "build", "-DBUILD_TESTING=OFF", *std_cmake_args
    system "cmake", "--build", "build"
    system "cmake", "--install", "build"
  end

  test do
    assert_match "Musical Spectrum Analyzer", shell_output("#{bin}/spectrum_analyzer --version")

    rate = 48_000
    pcm = Array.new(4800) { |i| (16_000 * Math.sin(2 * Math::PI * 440 * i / rate)).round }.pack("s<*")
    header = ["RIFF", 36 + pcm.bytesize, "WAVEfmt ", 16, 1, 1, rate, 2 * rate, 2, 16, "data", pcm.bytesize]
    (testpath/"tone.wav").binwrite(header.pack("a4Va8VvvVVvva4V") + pcm)
    system bin/"msa", "tone.wav", "tone.png", "--channel", "1", "-l", "A2", "-u", "A6"
    assert_equal "\x89PNG\r\n\x1a\n".b, File.binread("tone.png", 8)
    assert_equal [1560, 762], File.binread("tone.png", 8, 16).unpack("N2")
  end
end
