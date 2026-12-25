# typed: true
# frozen_string_literal: true

# Made by release/formula.sh in kaumnen/uq.
class Uq < Formula
  desc "Extremely fast processor for YAML, JSON, XML, TOML and more"
  homepage "https://github.com/kaumnen/uq"
  version "0.3.0"
  license all_of: ["MIT", "Apache-2.0", "BSD-2-Clause", "BSD-3-Clause", "MPL-2.0"]

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/kaumnen/uq/releases/download/v0.3.0/uq_darwin_arm64.tar.gz"
      sha256 "71fe99996d55745befc9b6f3fe37659fa5087fdfffbc28e7506e507e406752b1"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/kaumnen/uq/releases/download/v0.3.0/uq_linux_amd64.tar.gz"
      sha256 "38c207656b3fb228fbd221a671eb0c3adf82fce10e3bae6316d3fd7bef1c95e6"
    end
    on_arm do
      url "https://github.com/kaumnen/uq/releases/download/v0.3.0/uq_linux_arm64.tar.gz"
      sha256 "33127dc560578f61d5c19011b404b85b109d3171c1e9445b1416413ce3895b1f"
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
