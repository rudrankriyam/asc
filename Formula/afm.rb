# typed: false
# frozen_string_literal: true

class Afm < Formula
  desc "Test prompts against Apple's on-device model from the terminal"
  homepage "https://github.com/rudrankriyam/Foundation-Models-Framework-CLI"
  url "https://github.com/rudrankriyam/Foundation-Models-Framework-CLI/releases/download/0.3.0/afm_0.3.0_macOS_universal"
  version "0.3.0"
  sha256 "08024ecad7537c42cc42025f75f7352bfb20a4239c1388050dea8f2f3151d170"
  license "MIT"

  livecheck do
    url :stable
    strategy :github_latest
  end

  depends_on macos: :tahoe

  def install
    bin.install "afm_0.3.0_macOS_universal" => "afm"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/afm --version")
  end
end
