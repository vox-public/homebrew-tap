class Vox < Formula
  desc "Command-line workflow tools for vox.ai"
  homepage "https://www.tryvox.co"
  license "MIT"

  bottle do
    root_url "https://github.com/vox-public/homebrew-tap/releases/download/v1.4.0"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:    "acee3e33978d2defd57f8a75aa24f65f536f3b893369a09905ef8e22ca00b07f"
    sha256 cellar: :any_skip_relocation, arm64_sequoia:  "596ec0f951cc14440b61e5b5956fe9b1f9e5267cec5d55242b228977616644ed"
    sha256 cellar: :any_skip_relocation, arm64_sonoma:   "0d87a06ccfc215ec3a701573b8873dbe8feae28fb834abf9c059a8fcf8554e4f"
    sha256 cellar: :any_skip_relocation, tahoe:          "80cd140a088b0496cdd8a6b4ec9c0f0bc84ef6ff3328dab2cc623497925081b0"
    sha256 cellar: :any_skip_relocation, sequoia:        "488025de4d0d6a3850f5391b51be954f1686b63eb4ec3c28d05d1d64da252bb5"
    sha256 cellar: :any_skip_relocation, sonoma:         "14540083c1e976c5f161c122a5802e039442b6088e7c1dfa1336c64692dae915"
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/vox-public/homebrew-tap/releases/download/v1.4.0/vox-v1.4.0-darwin-arm64.tar.gz"
      sha256 "e3a8345bdfc5b97dfd8788a99ad71e1246272b86ceab643702186b9d058b529f"
    else
      url "https://github.com/vox-public/homebrew-tap/releases/download/v1.4.0/vox-v1.4.0-darwin-x64.tar.gz"
      sha256 "f772c648a942fbd8a32524e950d099d6404f86e22db8a0c2adf7c28a1646e0c4"
    end
  end

  def install
    bin.install "vox"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/vox --version")
  end
end
