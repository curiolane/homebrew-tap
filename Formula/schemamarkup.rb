class Schemamarkup < Formula
  desc "Schema Markup"
  homepage "https://schemamarkup.app/cli"
  version "1.202612.2"

  if OS.mac? && Hardware::CPU.intel?
    url "https://releases.curiolane.com/schemamarkup-cli/1.202612.2/schemamarkup-cli-1.202612.2-darwin-amd64.zip"
    sha256 "f666117d5c0958eefc62afe89812918ba2fc43bcd11de8dc943bae521f3a78ad"
  end

  if OS.mac? && Hardware::CPU.arm?
    url "https://releases.curiolane.com/schemamarkup-cli/1.202612.2/schemamarkup-cli-1.202612.2-darwin-arm64.zip"
    sha256 "be3521c96f3e0947f42ff7b0372a7c7a6d9818e531c925bb9711cd4779d14e11"
  end

  if OS.linux? && Hardware::CPU.intel?
    url "https://releases.curiolane.com/schemamarkup-cli/1.202612.2/schemamarkup-cli-1.202612.2-linux-amd64.tar.gz"
    sha256 "7b5e84a7377d6599220663b9ea8f810c12d26550d41b80f9fd93412fe3e3a2c7"
  end

  if OS.linux? && Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
    url "https://releases.curiolane.com/schemamarkup-cli/1.202612.2/schemamarkup-cli-1.202612.2-linux-arm64.tar.gz"
    sha256 "4457ddebe63616c1fe1bf470c040ecbdace838768c8a86b411fe514824ccd6c1"
  end

  def install
    bin.install "schemamarkup"
  end

  test do
    system "#{bin}/schemamarkup --version"
  end
end
