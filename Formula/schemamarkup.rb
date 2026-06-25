class Schemamarkup < Formula
  desc "Schema Markup"
  homepage "https://schemamarkup.app/cli"
  version "1.202606.4"

  if OS.mac? && Hardware::CPU.intel?
    url "https://releases.curiolane.com/schemamarkup-cli/1.202606.4/schemamarkup-cli-1.202606.4-darwin-amd64.zip"
    sha256 "6d90168d0b7049a4d759186c4d7720efa2986998a8ebb0a127f373269a77400e"
  end

  if OS.mac? && Hardware::CPU.arm?
    url "https://releases.curiolane.com/schemamarkup-cli/1.202606.4/schemamarkup-cli-1.202606.4-darwin-arm64.zip"
    sha256 "7180aec2483b8916dd4890df839b44119339c88b8ca0ea9b31c3c023c539fc8a"
  end

  if OS.linux? && Hardware::CPU.intel?
    url "https://releases.curiolane.com/schemamarkup-cli/1.202606.4/schemamarkup-cli-1.202606.4-linux-amd64.tar.gz"
    sha256 "9cb6a656d1ae40554733fddc784765e36b2dcc40405902fb43a136720d0af4cd"
  end

  if OS.linux? && Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
    url "https://releases.curiolane.com/schemamarkup-cli/1.202606.4/schemamarkup-cli-1.202606.4-linux-arm64.tar.gz"
    sha256 "db1ac854ecd2ec357e712d0ab49deb5e2a9fa2f9892aa434ce70dae1839aef67"
  end

  def install
    bin.install "schemamarkup"
  end

  test do
    system "#{bin}/schemamarkup --version"
  end
end
