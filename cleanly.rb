class Cleanly < Formula
  desc "Clean your files with options for miles."
  homepage "https://github.com/thecatthatflies/cleanly"
  url "https://github.com/thecatthatflies/cleanly/archive/53adad9f53a028c26de5b9740907b5d60e66981a.tar.gz"
  version "2.0.0"
  sha256 "b71138b0a1ee04496422232d6b8ad83433d578e8fecfa0f85c21998cd99dabd1"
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
