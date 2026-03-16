class Cleanly < Formula
  desc "Sort any folder by file type, category, or custom rules"
  homepage "https://github.com/thecatthatflies/cleanly"
  url "https://github.com/thecatthatflies/cleanly/archive/refs/tags/v1.0.0.tar.gz"
  sha256 "27e8d45cfe5dd2393eed2bb941ce2871ea54f2f8999dced9fe548e3f3e3ab8ed"
  license "MIT"

  depends_on "go" => :build

  def install
    system "go", "build", *std_go_args(ldflags: "-s -w"), "."
  end

  test do
    system "#{bin}/cleanly", "-v"
  end
end
