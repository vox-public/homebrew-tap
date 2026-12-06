class Vox < Formula
  desc "Command-line workflow tools for vox.ai"
  homepage "https://www.tryvox.co"
  license "MIT"

  bottle do
    root_url "https://github.com/vox-public/homebrew-tap/releases/download/v1.1.0"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:    "3864bbccdd671247e03ea406a593089c7e0e6a0f35b59aed805392a6fe850666"
    sha256 cellar: :any_skip_relocation, arm64_sequoia:  "fb56ce46b652b66c84db78fa6264122c766a1853dca337da62abddae4beed1ce"
    sha256 cellar: :any_skip_relocation, arm64_sonoma:   "7dc823a6f2ba4b706bda14e39ea47bc032ae5b8271bb172f7ae2b2680bc1eadb"
    sha256 cellar: :any_skip_relocation, tahoe:          "e20b2332df6e3c9affebf2fb673110284c8ecf2928349778b502fd5169992cc4"
    sha256 cellar: :any_skip_relocation, sequoia:        "5bd72ed6966b46656f0ed2234eb5bf6adb3751cb5fda51b864838697f3ac01a7"
    sha256 cellar: :any_skip_relocation, sonoma:         "3fd1fccd986ba19b89c55367c42fe6099e0f663f37d252e6e03724979aaf1d57"
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/vox-public/homebrew-tap/releases/download/v1.1.0/vox-v1.1.0-darwin-arm64.tar.gz"
      sha256 "b3ce70755eef07d38c2a0e2e2f11b07ee0823e4b3d4ed5059ab280c196f6b578"
    else
      url "https://github.com/vox-public/homebrew-tap/releases/download/v1.1.0/vox-v1.1.0-darwin-x64.tar.gz"
      sha256 "28bf7196b766c0e005c2b5b82650d5132ee179e5a121f66f4ca1c7dc475ab3b7"
    end
  end

  def install
    bin.install "vox"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/vox --version")
  end
end
