# typed: true
# frozen_string_literal: true

# Made by release/formula.sh in kaumnen/uq.
class Uq < Formula
  desc "Extremely fast processor for YAML, JSON, XML, TOML and more"
  homepage "https://github.com/kaumnen/uq"
  version "0.3.1"
  license all_of: ["MIT", "Apache-2.0", "BSD-2-Clause", "BSD-3-Clause", "MPL-2.0"]

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/kaumnen/uq/releases/download/v0.3.1/uq_darwin_arm64.tar.gz"
      sha256 "cb65d848a3d7cb43f323a864f004db0935b759ebe03d702179326ecd080c5edd"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/kaumnen/uq/releases/download/v0.3.1/uq_linux_amd64.tar.gz"
      sha256 "4a67ac2e39034425f23504a3fc54f2693ff1e78bb0a0777419e0b0c1633e5380"
    end
    on_arm do
      url "https://github.com/kaumnen/uq/releases/download/v0.3.1/uq_linux_arm64.tar.gz"
      sha256 "5a75d2a1c481014ee79453d3a4f171ff8c7f2892bb665f5f5572b99dfb11ed97"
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
