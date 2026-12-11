class Vox < Formula
  desc "Command-line workflow tools for vox.ai"
  homepage "https://www.tryvox.co"
  license "MIT"

  bottle do
    root_url "https://github.com/vox-public/homebrew-tap/releases/download/v1.2.0"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:    "565936aa72713442084d2055b0a397d43dbb35a4709f20cf838ee876395570b7"
    sha256 cellar: :any_skip_relocation, arm64_sequoia:  "b3ee3d35d6263488d3e6bb9a010878b0ed08837e6cf04f6ce3991eebc8987c56"
    sha256 cellar: :any_skip_relocation, arm64_sonoma:   "1d2496f97710647224a89e041fa554ece89a3b9b407cc3a5287b5d89b5068d2c"
    sha256 cellar: :any_skip_relocation, tahoe:          "ac40e7499d2b3c5dc85781914a29d9107de1d95721c6fcc79746e526cc39e854"
    sha256 cellar: :any_skip_relocation, sequoia:        "7e8fe8ec6521433eb4e1e953213f4c2238e12e6d007af31ad2fbe7bb26a4fd4a"
    sha256 cellar: :any_skip_relocation, sonoma:         "9ec7c06f33b27bccf576f5eb487190e05b68b57c8de5d12db1f0588d2960fe60"
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/vox-public/homebrew-tap/releases/download/v1.2.0/vox-v1.2.0-darwin-arm64.tar.gz"
      sha256 "8d98ba28f213191ccfc0fa1c9999a7e7e7f844ece2c97240a34166d91650ae6c"
    else
      url "https://github.com/vox-public/homebrew-tap/releases/download/v1.2.0/vox-v1.2.0-darwin-x64.tar.gz"
      sha256 "8fa342a8dce6ce4943e66d27b35770b1696a36cd93df1ff47076c04ad79980ae"
    end
  end

  def install
    bin.install "vox"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/vox --version")
  end
end
