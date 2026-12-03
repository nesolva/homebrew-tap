class Localci < Formula
  desc "localci command line tool"
  homepage "https://github.com/nesolva/localci"
  version "0.2.0"

  on_macos do
    on_arm do
      url "https://github.com/nesolva/localci/releases/download/v0.2.0/localci_0.2.0_darwin_arm64.tar.gz"
      sha256 "0225489c80b1e4784114032db258912207418a8423b1d29497f46dc82b866c44"
    end
    on_intel do
      url "https://github.com/nesolva/localci/releases/download/v0.2.0/localci_0.2.0_darwin_amd64.tar.gz"
      sha256 "01399625e89fbec1cfcdb2737b88e30ef214c8c4ba45d351e670d734754344f1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nesolva/localci/releases/download/v0.2.0/localci_0.2.0_linux_arm64.tar.gz"
      sha256 "c094c6e7b02bcdd7e91db8015d792109615d0bbc38a54f0b383ebfea3fc1d697"
    end
    on_intel do
      url "https://github.com/nesolva/localci/releases/download/v0.2.0/localci_0.2.0_linux_amd64.tar.gz"
      sha256 "efd0a510952545964ab8ea3a711d5f23238d9194b4f91d99b725cf5877d61fe7"
    end
  end

  def install
    bin.install "localci"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/localci version")
  end
end
