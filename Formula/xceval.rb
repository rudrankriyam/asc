# typed: false
# frozen_string_literal: true

class Xceval < Formula
  desc "Run and inspect Apple Evaluations workflows from the command-line"
  homepage "https://github.com/rudrankriyam/Evaluations-Framework-CLI"
  url "https://github.com/rudrankriyam/Evaluations-Framework-CLI/releases/download/1.1.0/xceval_1.1.0_macOS_universal"
  version "1.1.0"
  sha256 "4b9b7d79ea8c17d40415ee541b5b5d6228eea63a4ebdeb02310261d2a681ebe1"
  license "MIT"

  livecheck do
    url :stable
    strategy :github_latest
  end

  depends_on :macos

  def install
    bin.install "xceval_1.1.0_macOS_universal" => "xceval"
  end

  test do
    assert_match "Apple Evaluations", shell_output("#{bin}/xceval --help")
  end
end
