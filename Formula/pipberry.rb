class Pipberry < Formula
  desc "Distributed log that lives in object storage and nowhere else"
  homepage "https://jackeddisciple.github.io/pipberry/"
  license "MIT"

  bottle do
    root_url "https://github.com/jackeddisciple/pipberry/releases/download/v0.1.9"
    sha256 cellar: :any_skip_relocation, arm64_sonoma: "3c074c8f0b7e80d8eb0d56265363a27719a142709a7c1b0011f2877339ca8eff"
    sha256 cellar: :any_skip_relocation, sonoma:       "208325ba449cf8b942e5964719170c764ee48f6fed2fb257213a690c26bae9ea"
    sha256 cellar: :any_skip_relocation, arm64_linux:  "6b62843d1ca8859db8d2ce1f69974e90040ed1009311b77f24df461b119a9ac3"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "8ba41de7187ded15cd28c76126d2f95b4a63d16372aaa7f5fa771c87064658c3"
  end

  on_macos do
    on_arm do
      url "https://github.com/jackeddisciple/pipberry/releases/download/v0.1.9/pipberry_0.1.9_darwin_arm64.tar.gz"
      sha256 "931db74f13503af1c083855ae523672bc6b29c7976811e442709c31ea0fff5ef"
    end
    on_intel do
      url "https://github.com/jackeddisciple/pipberry/releases/download/v0.1.9/pipberry_0.1.9_darwin_amd64.tar.gz"
      sha256 "6923650d7121f6a886ee0baaa259835740495e4680507612b7e909b82898bac5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/jackeddisciple/pipberry/releases/download/v0.1.9/pipberry_0.1.9_linux_arm64.tar.gz"
      sha256 "535861c22a7f53b756707c9761362967c63af36586bde9c89e8cc6440955ad8b"
    end
    on_intel do
      url "https://github.com/jackeddisciple/pipberry/releases/download/v0.1.9/pipberry_0.1.9_linux_amd64.tar.gz"
      sha256 "ced5f4c3e591a073ad458a553d29fc96896d5c9bf92fbb0699cd577545b345eb"
    end
  end

  def install
    bin.install "pipberry", "pipberry-verify"
    pkgshare.install "examples"
  end

  test do
    system bin/"pipberry", "sim", "run", "--scenario", "delayed-apply", "--seed", "42", "--dump", "snap"
    system bin/"pipberry", "verify", "snap", "--deep"
  end
end
