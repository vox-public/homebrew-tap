class Vox < Formula
  desc "Command-line workflow tools for vox.ai"
  homepage "https://www.tryvox.co"
  license "MIT"

  bottle do
    root_url "https://github.com/vox-public/homebrew-tap/releases/download/v1.0.3"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:    "d95013933b61b87b402d3e5e2ab383fb7bdc0d1919598e7b95711173eb6e34fa"
    sha256 cellar: :any_skip_relocation, arm64_sequoia:  "24b8aea73a638a6784c01e3ccb082ba2b71bc05f763188156b9cd52b1e88c782"
    sha256 cellar: :any_skip_relocation, arm64_sonoma:   "24f8d8c9600620e0eef29b99e05216567df9c0de74eef9cb7dacdcb75104a1ee"
    sha256 cellar: :any_skip_relocation, tahoe:          "da6255e28bde7f22f50527230a259d5bb6c258f2f82a0750de7682038fa44d98"
    sha256 cellar: :any_skip_relocation, sequoia:        "33ded5e6e2019da17310fd6c516b525bfcdc7373e9dd31ce9f2104969affaa78"
    sha256 cellar: :any_skip_relocation, sonoma:         "03b222bbf46dde91230e019f4fdebf667f518d6f066b35b599fb3f5174d06c57"
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/vox-public/homebrew-tap/releases/download/v1.0.3/vox-v1.0.3-darwin-arm64.tar.gz"
      sha256 "fe9eae0352a019e5a35815b068854d8b00e4c659ddfa3c845d1bc59921ac5dcb"
    else
      url "https://github.com/vox-public/homebrew-tap/releases/download/v1.0.3/vox-v1.0.3-darwin-x64.tar.gz"
      sha256 "c4c2fe6202380ba46b47c15dcc9a59cb28fdd7b45997a394a0dffc9902e2dbed"
    end
  end

  def install
    bin.install "vox"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/vox --version")
  end
end
