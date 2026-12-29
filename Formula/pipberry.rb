class Pipberry < Formula
  desc "Distributed log that lives in object storage and nowhere else"
  homepage "https://jackeddisciple.github.io/pipberry/"
  license "MIT"

  bottle do
    root_url "https://github.com/jackeddisciple/pipberry/releases/download/v0.2.0"
    sha256 cellar: :any_skip_relocation, arm64_sonoma: "8bb86c6388550ec1e1ba73084aa32459a31daa2711728f04fb37a316fe6c2f1a"
    sha256 cellar: :any_skip_relocation, sonoma:       "6cd8dd86747fc52da9d5bc8b5308a8915d71c15dd207ef3cf2fb827a5acf276a"
    sha256 cellar: :any_skip_relocation, arm64_linux:  "92e266434b9079574828abbe0fa8107ac380aab44aae5ec62963533fbc99b7be"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "068ed0b43457ba19e2b2bcd3e700ad6b6c5651c20df4174af3962eb01ffa00fc"
  end

  on_macos do
    on_arm do
      url "https://github.com/jackeddisciple/pipberry/releases/download/v0.2.0/pipberry_0.2.0_darwin_arm64.tar.gz"
      sha256 "9cc578a6bc622c06374a8a9a5d7e24c399a8581846460d51eb3d1503a35e36da"
    end
    on_intel do
      url "https://github.com/jackeddisciple/pipberry/releases/download/v0.2.0/pipberry_0.2.0_darwin_amd64.tar.gz"
      sha256 "8da02d3e799432ed97d363af1e0f8cbf217e2db9d231c77f2b85efe860802949"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/jackeddisciple/pipberry/releases/download/v0.2.0/pipberry_0.2.0_linux_arm64.tar.gz"
      sha256 "d2a8342fb25088f320808cebe0aee61e37909f72e51f05a192e56e6a2daa9756"
    end
    on_intel do
      url "https://github.com/jackeddisciple/pipberry/releases/download/v0.2.0/pipberry_0.2.0_linux_amd64.tar.gz"
      sha256 "4247e8672526dbb1f61e077b43d573aec7124e069f24315fc5a24e8a2b22db0f"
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
