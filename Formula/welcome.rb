# Generated from Dakka11/welcome:packaging/tap.rb.in by the release workflow.
class Welcome < Formula
  desc "Configurable terminal greeting with native system and network statistics"
  homepage "https://github.com/Dakka11/welcome"
  version "0.1.1"

  on_macos do
    on_arm do
      url "https://github.com/Dakka11/welcome/releases/download/v0.1.1/welcome_0.1.1_darwin_arm64.tar.gz"
      sha256 "67b516c0eeae2e6ef160e213fd3f87eb8db679a018d2a323c3775e5224cb1582"
    end
    on_intel do
      url "https://github.com/Dakka11/welcome/releases/download/v0.1.1/welcome_0.1.1_darwin_amd64.tar.gz"
      sha256 "4702a38bd9c61097266005071db43d2e131ecf13d85a2e04eccd431e7b64b097"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Dakka11/welcome/releases/download/v0.1.1/welcome_0.1.1_linux_arm64.tar.gz"
      sha256 "192efaa3af2bf24065b2404d1b3ccea8426f2dafebd80f4d339a041fea204cdb"
    end
    on_intel do
      url "https://github.com/Dakka11/welcome/releases/download/v0.1.1/welcome_0.1.1_linux_amd64.tar.gz"
      sha256 "24fe9e07e021765fa126c3e14adaea22cc1ffac0361e09ac89416704416ac343"
    end
  end

  def install
    bin.install "bin/welcome"
    pkgshare.install "share/doc/welcome/THIRD-PARTY-NOTICES"
  end

  test do
    ENV["WELCOME_OFFLINE"] = "1"
    ENV["COLUMNS"] = "100"
    output = shell_output(bin/"welcome")
    assert_match "Welcome back,", output
    assert_match "Ready when you are.", output
    refute_match "IPv4:", output
    assert_path_exists pkgshare/"THIRD-PARTY-NOTICES"
  end
end
