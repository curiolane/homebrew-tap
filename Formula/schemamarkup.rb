class Schemamarkup < Formula
  desc "Schema Markup"
  homepage "https://schemamarkup.app/cli"
  version "1.202612.1"

  if OS.mac? && Hardware::CPU.intel?
    url "https://releases.curiolane.com/schemamarkup-cli/1.202612.1/schemamarkup-cli-1.202612.1-darwin-amd64.zip"
    sha256 "4545bdca38566b8d2eb4989988553b725790e983af1523a042ac59e4354650c7"
  end

  if OS.mac? && Hardware::CPU.arm?
    url "https://releases.curiolane.com/schemamarkup-cli/1.202612.1/schemamarkup-cli-1.202612.1-darwin-arm64.zip"
    sha256 "6774621c9a1f825386fc152b52f735ca6a01c4467c29b34d8fef3780a792b7ac"
  end

  if OS.linux? && Hardware::CPU.intel?
    url "https://releases.curiolane.com/schemamarkup-cli/1.202612.1/schemamarkup-cli-1.202612.1-linux-amd64.tar.gz"
    sha256 "28239f0398e3b94c99dc0cc66a01fbdcc13ea5a625aa1c229c13b6a7a77c99ea"
  end

  if OS.linux? && Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
    url "https://releases.curiolane.com/schemamarkup-cli/1.202612.1/schemamarkup-cli-1.202612.1-linux-arm64.tar.gz"
    sha256 "1e23352b8bba316dbe58fd66d0b5e0ad0b16c7c8b75c8e9a7ee30f76ca00523a"
  end

  def install
    bin.install "schemamarkup"
  end

  test do
    system "#{bin}/schemamarkup --version"
  end
end
