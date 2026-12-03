class Schemamarkup < Formula
  desc "Schema Markup"
  homepage "https://schemamarkup.app/cli"
  version "1.202612.0"

  if OS.mac? && Hardware::CPU.intel?
    url "https://releases.curiolane.com/schemamarkup-cli/1.202612.0/schemamarkup-cli-1.202612.0-darwin-amd64.zip"
    sha256 "77cce30db1908d38fc1995da6c897ba6a9308c4532b0fcaa60eaaaa99d02163a"
  end

  if OS.mac? && Hardware::CPU.arm?
    url "https://releases.curiolane.com/schemamarkup-cli/1.202612.0/schemamarkup-cli-1.202612.0-darwin-arm64.zip"
    sha256 "eb6e0d2ba8089704b790da4f8d964e039dc6a3257501fe4ce747d92fb47e7de9"
  end

  if OS.linux? && Hardware::CPU.intel?
    url "https://releases.curiolane.com/schemamarkup-cli/1.202612.0/schemamarkup-cli-1.202612.0-linux-amd64.tar.gz"
    sha256 "40dbcdcbc97cc6c5428cc1a1b591cd329634b2613ae4b018026a9f23fdcf8ccf"
  end

  if OS.linux? && Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
    url "https://releases.curiolane.com/schemamarkup-cli/1.202612.0/schemamarkup-cli-1.202612.0-linux-arm64.tar.gz"
    sha256 "d00781ae19dabdaef8e603c714c5b3413aaf930b7692748fe279d45871d233a4"
  end

  def install
    bin.install "schemamarkup"
  end

  test do
    system "#{bin}/schemamarkup --version"
  end
end
