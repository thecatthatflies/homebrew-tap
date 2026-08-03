class Cleanly < Formula
  desc "Safely organize and clean folders on macOS"
  homepage "https://github.com/thecatthatflies/cleanly"
  url "https://github.com/thecatthatflies/cleanly/archive/2564d5bb663b1fa7bbdacf1bfd3f0a653729d7d3.tar.gz"
  version "2.0.0"
  sha256 "66a66df03fb32a5348271d72bfc2be55c4cd2f1b25ecd0ebac7e20cb57def218"
  license "MIT"

  depends_on xcode: ["15.0", :build]
  depends_on macos: :ventura

  def install
    system "swift", "build", "--configuration", "release", "--disable-sandbox"
    bin.install ".build/release/cleanly"
  end

  test do
    ENV["CLEANLY_HOME"] = testpath/"state"

    assert_match "cleanly v2.0.0", shell_output("#{bin}/cleanly --version")
    assert_match "cleanly settings", shell_output("#{bin}/cleanly help")

    (testpath/"files").mkpath
    (testpath/"files/photo.jpg").write "image"
    output = shell_output("#{bin}/cleanly preview #{testpath}/files")
    assert_match "Images/photo.jpg", output
    assert_path_exists testpath/"files/photo.jpg"
  end
end
