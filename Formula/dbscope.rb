class Dbscope < Formula
  desc "Read-only schema intelligence for SQL databases"
  homepage "https://github.com/jayvenn21/dbscope"
  version "0.2.2"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/jayvenn21/dbscope/releases/download/v0.2.2/dbscope-v0.2.2-aarch64-apple-darwin.tar.gz"
      sha256 "7ad16e986545bfefd4380023af3e89d3fa38d47581306b115ebd2191efbe2a0a"
    else
      url "https://github.com/jayvenn21/dbscope/releases/download/v0.2.2/dbscope-v0.2.2-x86_64-apple-darwin.tar.gz"
      sha256 "ddb51ccc0900c68809751a30da4ff809ed1bbf84e134d893d54b878233e773f7"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/jayvenn21/dbscope/releases/download/v0.2.2/dbscope-v0.2.2-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "24843d0aba54bb270e77fc42c9da040526cdf6acec16b398a91087c46fcaa462"
    else
      url "https://github.com/jayvenn21/dbscope/releases/download/v0.2.2/dbscope-v0.2.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "66906a638b3c40b3c55c0f398c86027cdeff65cfe90f4465139f7cb72f589058"
    end
  end

  def install
    bin.install "dbscope"
  end

  test do
    assert_match "dbscope", shell_output("#{bin}/dbscope --version")
  end
end
