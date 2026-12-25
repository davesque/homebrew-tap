class Flowless < Formula
  desc "Terminal pager that flows text across side-by-side panes"
  homepage "https://github.com/davesque/flowless"
  url "https://github.com/davesque/flowless/releases/download/v1.0.0/flowless-1.0.0.tar.gz"
  sha256 "532c0eb7094c04e0f18580c964df5aef166540c7d99b67279484b602ee3f5c52"
  license "MIT"

  depends_on "rust" => :build

  def fetch
    system "cargo", "fetch", *std_cargo_fetch_args
  end

  def install
    system "cargo", "install", *std_cargo_args
    doc.install "THIRD_PARTY_NOTICES.txt"
  end

  test do
    assert_equal "flowless #{version}", shell_output("#{bin}/flowless --version").strip
    assert_equal "[\n  1,\n  2\n]\n", pipe_output("#{bin}/flowless -f json", "[1,2]", 0)
  end
end
