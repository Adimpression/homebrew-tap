class DotdiwTrackerJira < Formula
  desc "Jira Cloud tracker adapter for dotdiw"
  homepage "https://github.com/Adimpression/dotdiw"
  # Checksum computed from the downloaded v6.0.0 tag archive.
  url "https://github.com/Adimpression/dotdiw/archive/refs/tags/v6.0.0.tar.gz"
  sha256 "272dbf2e06f31c0d0244d1773cf0d025d1cdb5b9e4d3afc4fbf6a834c43dc6f6"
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
