class Localci < Formula
  desc "localci command line tool"
  homepage "https://github.com/nesolva/localci"
  version "0.2.2"

  on_macos do
    on_arm do
      url "https://github.com/nesolva/localci/releases/download/v0.2.2/localci_0.2.2_darwin_arm64.tar.gz"
      sha256 "e37e922717d1c30b3a97e7fe1069f82fc26d9d1583b63fa29f7db4ed3195eb3e"
    end
    on_intel do
      url "https://github.com/nesolva/localci/releases/download/v0.2.2/localci_0.2.2_darwin_amd64.tar.gz"
      sha256 "22221415f73b543514f873322be9ab836cbd18aa41ebec7f8599b7804335dbd1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nesolva/localci/releases/download/v0.2.2/localci_0.2.2_linux_arm64.tar.gz"
      sha256 "0c0c4ede3926a034e90c253b4ee3648b239a7815bd7b47e1ed2cae017e84e07a"
    end
    on_intel do
      url "https://github.com/nesolva/localci/releases/download/v0.2.2/localci_0.2.2_linux_amd64.tar.gz"
      sha256 "9f811b6d6cc9784910ee4ffc23391141b48b11021e1b59a77b895edb877d294e"
    end
  end

  def install
    bin.install "localci"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/localci version")
  end
end
