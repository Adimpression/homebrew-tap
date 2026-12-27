class DotdiwTrackerJira < Formula
  desc "Jira Cloud tracker adapter for dotdiw"
  homepage "https://github.com/Adimpression/dotdiw"
  # Checksum computed from the downloaded v6.1.0 tag archive.
  url "https://github.com/Adimpression/dotdiw/archive/refs/tags/v6.1.0.tar.gz"
  sha256 "0e80de1156cc4ed0483e6bf955262c24ecb11323dbafc8bd9df289f3f6230c85"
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
