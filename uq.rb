# typed: true
# frozen_string_literal: true

# Made by release/formula.sh in kaumnen/uq.
class Uq < Formula
  desc "Extremely fast processor for YAML, JSON, XML, TOML and more"
  homepage "https://github.com/kaumnen/uq"
  version "0.3.2"
  license all_of: ["MIT", "Apache-2.0", "BSD-2-Clause", "BSD-3-Clause", "MPL-2.0"]

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/kaumnen/uq/releases/download/v0.3.2/uq_darwin_arm64.tar.gz"
      sha256 "4e7c62dd17af7fa9877cd173f285c2bfc12ed30e8ed0131aa215cf87c06bbcd8"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/kaumnen/uq/releases/download/v0.3.2/uq_linux_amd64.tar.gz"
      sha256 "f247aea424be8f8ab455a3c91b100feca1c0ac304a2297122be92eb1a3ce01eb"
    end
    on_arm do
      url "https://github.com/kaumnen/uq/releases/download/v0.3.2/uq_linux_arm64.tar.gz"
      sha256 "06c155c5f6b194fcc631d71b8c63cd7db6120c40356c8966bc11dab1676e3397"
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
