# typed: true
# frozen_string_literal: true

# Made by release/formula.sh in kaumnen/uq.
class Uq < Formula
  desc "Extremely fast processor for YAML, JSON, XML, TOML and more"
  homepage "https://github.com/kaumnen/uq"
  version "0.1.2"
  license all_of: ["MIT", "Apache-2.0", "BSD-2-Clause", "BSD-3-Clause", "MPL-2.0"]

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/kaumnen/uq/releases/download/v0.1.2/uq_darwin_arm64.tar.gz"
      sha256 "5b59b2e60715d999afe21365676eb746ca9707be23863edb080e07f74e2dc142"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/kaumnen/uq/releases/download/v0.1.2/uq_linux_amd64.tar.gz"
      sha256 "f5593e7f0dfbbb98972f558dfcec32111f52316ed5c29ba9b529931a3a3736a3"
    end
    on_arm do
      url "https://github.com/kaumnen/uq/releases/download/v0.1.2/uq_linux_arm64.tar.gz"
      sha256 "98f8d9986149655ece2e22b1365ff7b71e8e6650fc3386ec5f501f30d04d35fd"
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
