class Sct < Formula
  desc "Local-first SNOMED CT toolchain: RF2 → NDJSON, SQLite, Parquet, embeddings, MCP server"
  homepage "https://pacharanero.github.io/sct/"
  version "0.32.0"
  license "AGPL-3.0-or-later"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/pacharanero/sct/releases/download/v#{version}/sct-macos-aarch64.tar.gz"
      sha256 "1e9f144a98588bb7f7c914c63989eb4221bcdab746bd4073df38274310e49d28"
    else
      url "https://github.com/pacharanero/sct/releases/download/v#{version}/sct-macos-x86_64.tar.gz"
      sha256 "78871212db8d029b4c71d5e0f77abcf8675403f0ce9ec328a26a003160163686"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/pacharanero/sct/releases/download/v#{version}/sct-linux-aarch64.tar.gz"
      sha256 "312ebbe60908f4fa6391fdfcdf88c3ab6bd3ab55f5530cbec477ed5546ffee47"
    else
      url "https://github.com/pacharanero/sct/releases/download/v#{version}/sct-linux-x86_64.tar.gz"
      sha256 "64dbe57a313baf2e7ea2bfa9dc0a9feafba9215d66da78c94fc9db77cd3d49a7"
    end
  end

  def install
    bin.install "sct"
  end

  test do
    assert_match "sct #{version}", shell_output("#{bin}/sct --version")
  end
end
