# typed: true
# frozen_string_literal: true

# Made by release/formula.sh in kaumnen/uq.
class Uq < Formula
  desc "Extremely fast processor for YAML, JSON, XML, TOML and more"
  homepage "https://github.com/kaumnen/uq"
  version "0.3.3"
  license all_of: ["MIT", "Apache-2.0", "BSD-2-Clause", "BSD-3-Clause", "MPL-2.0"]

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/kaumnen/uq/releases/download/v0.3.3/uq_darwin_arm64.tar.gz"
      sha256 "425efc33af5b25ffa90830e6bf2b645972060c8d1ef90eeca35a367de906ab45"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/kaumnen/uq/releases/download/v0.3.3/uq_linux_amd64.tar.gz"
      sha256 "c6945acbe07a83d55a2251fd5d8f4fa16139fc8535965b40516f42fd0581690a"
    end
    on_arm do
      url "https://github.com/kaumnen/uq/releases/download/v0.3.3/uq_linux_arm64.tar.gz"
      sha256 "ea224d8c9a4d1e5648ac4f873f7a85ca0b84be54a4d416b7ddba89b76299e99a"
    end
  end

  def install
    bin.install "uq"
    prefix.install "LICENSES.txt"
  end

  test do
    assert_equal "2\n", pipe_output("#{bin}/uq .a.b", "a: {b: 2}\n")
  end
end
