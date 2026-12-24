# typed: true
# frozen_string_literal: true

# Made by release/formula.sh in kaumnen/uq.
class Uq < Formula
  desc "Extremely fast processor for YAML, JSON, XML, TOML and more"
  homepage "https://github.com/kaumnen/uq"
  version "0.1.0"
  license all_of: ["MIT", "Apache-2.0", "BSD-2-Clause", "BSD-3-Clause", "MPL-2.0"]

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/kaumnen/uq/releases/download/v0.1.0/uq_darwin_arm64.tar.gz"
      sha256 "71aeede49dc79f720a45758b49679d40a321d6a04561036733ce2664f78f61b4"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/kaumnen/uq/releases/download/v0.1.0/uq_linux_amd64.tar.gz"
      sha256 "0dd17fb230153b733107debab8f14f14353e94094883e62db86d0e8f5547e882"
    end
    on_arm do
      url "https://github.com/kaumnen/uq/releases/download/v0.1.0/uq_linux_arm64.tar.gz"
      sha256 "669f1384ca5787566ffb0f899dbe57b9d40efeb29102e52fb8b24fab437150df"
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
