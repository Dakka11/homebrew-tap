# Generated from Dakka11/welcome:packaging/tap.rb.in by the release workflow.
class Welcome < Formula
  desc "Configurable terminal greeting with native system and network statistics"
  homepage "https://github.com/Dakka11/welcome"
  version "0.1.2"

  on_macos do
    on_arm do
      url "https://github.com/Dakka11/welcome/releases/download/v0.1.2/welcome_0.1.2_darwin_arm64.tar.gz"
      sha256 "e5a49476bc5e4bb752d92b868c73504493767aa163e10d2e6b0b097577a6924d"
    end
    on_intel do
      url "https://github.com/Dakka11/welcome/releases/download/v0.1.2/welcome_0.1.2_darwin_amd64.tar.gz"
      sha256 "d26fac232814ae3a7cc88602eb9e088cf4b935954d47de05938549469eab87fa"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Dakka11/welcome/releases/download/v0.1.2/welcome_0.1.2_linux_arm64.tar.gz"
      sha256 "87075dd9cc69b35a49e150dcdc959fbbdcf106aff0ef425cf817c8aca56925ec"
    end
    on_intel do
      url "https://github.com/Dakka11/welcome/releases/download/v0.1.2/welcome_0.1.2_linux_amd64.tar.gz"
      sha256 "91bd09b57d3aa1ef486d71f30783b177660d71ee1391968182087d5aea4c5dbd"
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
