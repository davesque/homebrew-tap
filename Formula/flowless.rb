class Flowless < Formula
  desc "Terminal pager that flows text across side-by-side panes"
  homepage "https://github.com/davesque/flowless"

  bottle do
    root_url "https://github.com/davesque/homebrew-tap/releases/download/flowless-1.1.0"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "ef5dae9b4bf110a13dc35bab42a74bef5391cb70051a2457008da84d9858d031"
    sha256 cellar: :any,                 arm64_linux:   "d384f06121dff1b9ea697b1053f75285e84fe3eea01ae629540b9a7f1abeda21"
    sha256 cellar: :any,                 x86_64_linux:  "83a7340c8e4e5cd928f6a922e9107424c6395bdc58ad27353852602a5e6dea1b"
  end

  # Homebrew no longer ships Rust bottles for Intel Macs.
  USE_UNIVERSAL = (OS.mac? && Hardware::CPU.intel?).freeze
  if USE_UNIVERSAL
    url "https://github.com/davesque/flowless/releases/download/v1.1.0/flowless-1.1.0-macos-universal.tar.gz"
    sha256 "e6e89afbfc42813b3d20c08cc967364f8c5c2dfcd5efd3ab9ecb0059ff63d81e"
  else
    url "https://github.com/davesque/flowless/releases/download/v1.1.0/flowless-1.1.0.tar.gz"
    sha256 "aed299c910659e3c2fcca1d667b0e5b21491df0f4744ec7d4a3a00eac57a8251"
  end
  license "MIT"

  depends_on "rust" => :build unless USE_UNIVERSAL

  def fetch
    return if USE_UNIVERSAL

    system "cargo", "fetch", *std_cargo_fetch_args
  end

  def install
    if USE_UNIVERSAL
      bin.install "flowless"
    else
      system "cargo", "install", *std_cargo_args
    end
    doc.install "THIRD_PARTY_NOTICES.txt"
  end

  test do
    assert_equal "flowless #{version}", shell_output("#{bin}/flowless --version").strip
    assert_equal "[\n  1,\n  2\n]\n", pipe_output("#{bin}/flowless -f json", "[1,2]", 0)
    assert_equal "a  b\nx  y\n", pipe_output("#{bin}/flowless -l tsv -p", "a\tb\nx\ty\n", 0)
  end
end
