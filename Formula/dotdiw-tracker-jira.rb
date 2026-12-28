class DotdiwTrackerJira < Formula
  desc "Jira Cloud tracker adapter for dotdiw"
  homepage "https://github.com/Adimpression/dotdiw"
  # Checksum computed from the downloaded v6.2.2 tag archive.
  url "https://github.com/Adimpression/dotdiw/archive/refs/tags/v6.2.2.tar.gz"
  sha256 "8c7f7624c07e92bd53d05d7920940803da2ad32ae8ae6d97ba151f59805742a4"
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
