class Vox < Formula
  desc "Command-line workflow tools for vox.ai"
  homepage "https://www.tryvox.co"
  license "MIT"

  bottle do
    root_url "https://github.com/vox-public/homebrew-tap/releases/download/v1.3.0"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:    "03b9c8cb097ac6a228137c531bbd1654e3ab516290d60b45212dcb4927840d29"
    sha256 cellar: :any_skip_relocation, arm64_sequoia:  "c7f45d48e3a9fd2c08f8fc05e3dfe3f249807222e7561f5ef33cab56f065f600"
    sha256 cellar: :any_skip_relocation, arm64_sonoma:   "93f9cfd3698a1471ea8b80e33415078141804d2b120eb0ddcec4385d8f0da3f0"
    sha256 cellar: :any_skip_relocation, tahoe:          "5c298e1b484c822121e28a2bbd6cd11e79e747d09dacdf4e6e19b6e598f4e2dd"
    sha256 cellar: :any_skip_relocation, sequoia:        "13d755c4fe4653186ad4311db7a9d66fe303606b52655790c6bd8ab9fdf33eb4"
    sha256 cellar: :any_skip_relocation, sonoma:         "6c36d9054a7ca5b00fd7196e63f81731bea7b1a74d171231fd7b1acb1d709428"
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/vox-public/homebrew-tap/releases/download/v1.3.0/vox-v1.3.0-darwin-arm64.tar.gz"
      sha256 "cb8d3bb7eae1e1c3b425f67f1abc53a4bb2192529e4cf9ccb788d2d585610441"
    else
      url "https://github.com/vox-public/homebrew-tap/releases/download/v1.3.0/vox-v1.3.0-darwin-x64.tar.gz"
      sha256 "9ddb05022072576b3cdc3e1ac24cad6a2d100b876b8c323286f8cc6f16563b95"
    end
  end

  def install
    bin.install "vox"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/vox --version")
  end
end
