class Flowless < Formula
  desc "Terminal pager that flows text across side-by-side panes"
  homepage "https://github.com/davesque/flowless"
  url "https://github.com/davesque/flowless/releases/download/v1.0.0/flowless-1.0.0.tar.gz"
  sha256 "532c0eb7094c04e0f18580c964df5aef166540c7d99b67279484b602ee3f5c52"
  license "MIT"

  bottle do
    root_url "https://github.com/davesque/homebrew-tap/releases/download/flowless-1.0.0"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:  "7317288d224b4a70ff261973640a7031dde74d2c67b461f0b918548358cec502"
    sha256 cellar: :any,                 x86_64_linux: "76eaf97f1ef2be7a5570432f8ea5152f9927795a729d067c16c4e569485f9fdf"
  end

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
