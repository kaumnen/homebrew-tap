# typed: true
# frozen_string_literal: true

# Made by release/formula.sh in kaumnen/uq.
class Uq < Formula
  desc "Extremely fast processor for YAML, JSON, XML, TOML and more"
  homepage "https://github.com/kaumnen/uq"
  version "0.1.1"
  license all_of: ["MIT", "Apache-2.0", "BSD-2-Clause", "BSD-3-Clause", "MPL-2.0"]

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/kaumnen/uq/releases/download/v0.1.1/uq_darwin_arm64.tar.gz"
      sha256 "651c3791afb2ee1d2d0256aa8f17dfc9adfd7ba5a2c328aa1bf6727f561c3609"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/kaumnen/uq/releases/download/v0.1.1/uq_linux_amd64.tar.gz"
      sha256 "b0239696ea26a0f11c635da5fac29fc8cc518833b17ee23ef0719f53c4ad0e96"
    end
    on_arm do
      url "https://github.com/kaumnen/uq/releases/download/v0.1.1/uq_linux_arm64.tar.gz"
      sha256 "17ca0a7c320b0f2f8b264ca181d345f8f1be85b6b87f82ec8e7ef6d1e81991ab"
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
