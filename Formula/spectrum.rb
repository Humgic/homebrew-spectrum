class Spectrum < Formula
  desc "Render pitch-labelled spectrograms from audio files"
  homepage "https://github.com/Humgic/musical-spectrum"
  license "MIT"

  stable do
    url "https://github.com/Humgic/musical-spectrum/archive/refs/tags/v3.0.0.tar.gz"
    sha256 "054bce5e0a2917add3487e29c0f34d35a59753c88fd6ec4d069861c0f565a98f"

    depends_on "googletest" => :build
    depends_on "opencv"
  end

  head do
    url "https://github.com/Humgic/musical-spectrum.git", branch: "main"

    depends_on "libpng"
  end

  depends_on "cmake" => :build
  depends_on "fftw"
  depends_on "libsndfile"

  def install
    args = std_cmake_args
    args << "-DBUILD_TESTING=OFF" if build.head?
    system "cmake", "-S", ".", "-B", "build", *args
    system "cmake", "--build", "build"
    system "cmake", "--install", "build"
  end

  test do
    system bin/"spectrum_analyzer", "--version"
    if build.head?
      system bin/"msa", test_fixtures("test.wav"), "spectrum.png"
      assert_equal "\x89PNG\r\n\x1a\n".b, File.binread("spectrum.png", 8)
    end
  end
end
