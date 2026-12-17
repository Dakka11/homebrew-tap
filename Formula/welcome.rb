# Generated from Dakka11/welcome:packaging/tap.rb.in by the release workflow.
class Welcome < Formula
  desc "Configurable terminal greeting with native system and network statistics"
  homepage "https://github.com/Dakka11/welcome"
  license "MIT"
  version "0.2.0"

  on_macos do
    on_arm do
      url "https://github.com/Dakka11/welcome/releases/download/v0.2.0/welcome_0.2.0_darwin_arm64.tar.gz"
      sha256 "569a8837f67a2962af6c3dac64ba42817bb081ce5f7c6c1a3599654b97aaad1f"
    end
    on_intel do
      url "https://github.com/Dakka11/welcome/releases/download/v0.2.0/welcome_0.2.0_darwin_amd64.tar.gz"
      sha256 "dae0e3192b47d72c11af34d85bcab66da07fb85e50b718827a2198ae0d6bf30a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Dakka11/welcome/releases/download/v0.2.0/welcome_0.2.0_linux_arm64.tar.gz"
      sha256 "00b809ad1780067e19c4eb57529148e9076396d27683e38bbac281efe22406a6"
    end
    on_intel do
      url "https://github.com/Dakka11/welcome/releases/download/v0.2.0/welcome_0.2.0_linux_amd64.tar.gz"
      sha256 "f500e01235b411c9bbd0fe2d565d982a7151dcf8d58b579651447eaf60157209"
    end
  end

  def install
    bin.install "bin/welcome"
    pkgshare.install "share/doc/welcome/THIRD-PARTY-NOTICES"
  end

  def caveats
    <<~EOS
      Configure your banner and network lookups in ~/.config/welcome/config.json.
      If your shell aliases welcome, run #{HOMEBREW_PREFIX}/bin/welcome directly.
    EOS
  end

  test do
    assert_match "welcome #{version}", shell_output("#{bin}/welcome --version")
    ENV["WELCOME_OFFLINE"] = "1"
    ENV["COLUMNS"] = "100"
    output = shell_output(bin/"welcome")
    assert_match "Welcome back,", output
    assert_match "Ready when you are.", output
    refute_match "IPv4:", output
    assert_path_exists pkgshare/"THIRD-PARTY-NOTICES"
  end
end
