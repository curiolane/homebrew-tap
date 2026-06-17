class Schemamarkup < Formula
  desc "Schema Markup"
  homepage "https://schemamarkup.app/cli"
  version "1.202606.2"

  if OS.mac? && Hardware::CPU.intel?
    url "https://releases.curiolane.com/schemamarkup-cli/1.202606.2/schemamarkup-cli-1.202606.2-darwin-amd64.zip"
    sha256 "ca476c4cd4a657164c383a63112af117434509ddd1b92e067c168c19be8a357d"
  end

  if OS.mac? && Hardware::CPU.arm?
    url "https://releases.curiolane.com/schemamarkup-cli/1.202606.2/schemamarkup-cli-1.202606.2-darwin-arm64.zip"
    sha256 "63c6790cc21817b5d9a455ddf7b1cfa5012b95103a9d337d7dbffbf0550ef652"
  end

  if OS.linux? && Hardware::CPU.intel?
    url "https://releases.curiolane.com/schemamarkup-cli/1.202606.2/schemamarkup-cli-1.202606.2-linux-amd64.tar.gz"
    sha256 "ac7dae6309771b640f8141ca85423bb0ae86a26a0b7fda2c8982d1cef58a8fb1"
  end

  if OS.linux? && Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
    url "https://releases.curiolane.com/schemamarkup-cli/1.202606.2/schemamarkup-cli-1.202606.2-linux-arm64.tar.gz"
    sha256 "d686ffff8ee14e18b9447450580e290d6b30c1c9ccd3557e016876d789abbbb6"
  end

  def install
    bin.install "schemamarkup"
  end

  test do
    system "#{bin}/schemamarkup --version"
  end
end
