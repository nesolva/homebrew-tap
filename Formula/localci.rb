class Localci < Formula
  desc "localci command line tool"
  homepage "https://github.com/nesolva/localci"
  version "0.2.1"

  on_macos do
    on_arm do
      url "https://github.com/nesolva/localci/releases/download/v0.2.1/localci_0.2.1_darwin_arm64.tar.gz"
      sha256 "397e9cdd35a6701a8ba4d80836fec1667d6bcfcc54c3af114cb5d6217b63b1ce"
    end
    on_intel do
      url "https://github.com/nesolva/localci/releases/download/v0.2.1/localci_0.2.1_darwin_amd64.tar.gz"
      sha256 "6103ed2c8ffdf9db4c4104b41d71ff531eb253ff9ddfe69d57c8ffd1eb010152"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nesolva/localci/releases/download/v0.2.1/localci_0.2.1_linux_arm64.tar.gz"
      sha256 "19d15841b3b26a59155d291ef95b814baf24b604d67264956a78f5e064b48705"
    end
    on_intel do
      url "https://github.com/nesolva/localci/releases/download/v0.2.1/localci_0.2.1_linux_amd64.tar.gz"
      sha256 "b3931fe1e7445b2a82d3c9094775827875033118798c53228a358fe8fa13710e"
    end
  end

  def install
    bin.install "localci"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/localci version")
  end
end
