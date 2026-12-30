# typed: true
# frozen_string_literal: true

# Made by release/formula.sh in kaumnen/uq.
class Uq < Formula
  desc "Extremely fast processor for YAML, JSON, XML, TOML and more"
  homepage "https://github.com/kaumnen/uq"
  version "0.5.0"
  license all_of: ["MIT", "Apache-2.0", "BSD-2-Clause", "BSD-3-Clause", "MPL-2.0"]

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/kaumnen/uq/releases/download/v0.5.0/uq_darwin_arm64.tar.gz"
      sha256 "37c06efb2a5c176505e3c3448c14dae895fd983b92b3ba011c137b7195613e53"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/kaumnen/uq/releases/download/v0.5.0/uq_linux_amd64.tar.gz"
      sha256 "be92afad714cf14e04093ae4fa6f6727ee0cc7e6d55546be99ac19ba17e65df4"
    end
    on_arm do
      url "https://github.com/kaumnen/uq/releases/download/v0.5.0/uq_linux_arm64.tar.gz"
      sha256 "211f1ee4512a90502b04b999766a059d1beb685d036f4f0422ad1071ea610172"
    end
  end

  def install
    bin.install "uq"
    prefix.install "LICENSES.txt"
    generate_completions_from_executable(bin/"uq", "completion")
  end

  test do
    assert_equal "2\n", pipe_output("#{bin}/uq .a.b", "a: {b: 2}\n")
    assert_match "uq __complete", (zsh_completion/"_uq").read
  end
end
