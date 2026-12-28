# typed: true
# frozen_string_literal: true

# Made by release/formula.sh in kaumnen/uq.
class Uq < Formula
  desc "Extremely fast processor for YAML, JSON, XML, TOML and more"
  homepage "https://github.com/kaumnen/uq"
  version "0.4.0"
  license all_of: ["MIT", "Apache-2.0", "BSD-2-Clause", "BSD-3-Clause", "MPL-2.0"]

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/kaumnen/uq/releases/download/v0.4.0/uq_darwin_arm64.tar.gz"
      sha256 "e97e6fd5ca1789551cad0cd1a6cc3d364a6b19d17cf540fb23cec3d82b22a3c2"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/kaumnen/uq/releases/download/v0.4.0/uq_linux_amd64.tar.gz"
      sha256 "07df38227e0184882fd6d4b6d2d37190a13f41f5ad07c98d59f5d5278314276b"
    end
    on_arm do
      url "https://github.com/kaumnen/uq/releases/download/v0.4.0/uq_linux_arm64.tar.gz"
      sha256 "0f9b64b50e2134435422ac1a4120ec4c52f531bf0bb22eb5ba0279cabd1cbd26"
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
