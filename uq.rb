# typed: true
# frozen_string_literal: true

# Made by release/formula.sh in kaumnen/uq.
class Uq < Formula
  desc "Extremely fast processor for YAML, JSON, XML, TOML and more"
  homepage "https://github.com/kaumnen/uq"
  version "0.2.0"
  license all_of: ["MIT", "Apache-2.0", "BSD-2-Clause", "BSD-3-Clause", "MPL-2.0"]

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/kaumnen/uq/releases/download/v0.2.0/uq_darwin_arm64.tar.gz"
      sha256 "416010c8bb9f711038b9500c43e9c60dacb0edb7a5b82b84a4c5f63c556d0ed9"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/kaumnen/uq/releases/download/v0.2.0/uq_linux_amd64.tar.gz"
      sha256 "a5f3d232cd2142649be17bb3e0567ede4bd9a908aacbb85329a0edd936d3dd27"
    end
    on_arm do
      url "https://github.com/kaumnen/uq/releases/download/v0.2.0/uq_linux_arm64.tar.gz"
      sha256 "ac2d0a676309907ffffddac6740202c5d4d9313cdb9789436d59804bba3dfa03"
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
