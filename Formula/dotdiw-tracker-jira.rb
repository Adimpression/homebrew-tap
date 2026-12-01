class DotdiwTrackerJira < Formula
  desc "Jira Cloud tracker adapter for dotdiw"
  homepage "https://github.com/Adimpression/dotdiw"
  # Checksum computed from the downloaded v5.0.0 tag archive on 2026-12-01.
  url "https://github.com/Adimpression/dotdiw/archive/refs/tags/v5.0.0.tar.gz"
  sha256 "f1606fa63cc29375b32ca1b7e3c38134deafed7d54582290e68002fc3e0789d8"
  license "Apache-2.0"

  depends_on "adimpression/tap/dotdiw"

  def install
    (share/"dotdiw/trackers").install "trackers/jira.py"
  end

  test do
    # A tracker over a network cannot reach its service here. Its check runs
    # against a stub in dotdiw's own tests.
    listed = shell_output("dotdiw tracker list")
    assert_match "jira", listed
    refute_match "did not load", listed
  end
end
