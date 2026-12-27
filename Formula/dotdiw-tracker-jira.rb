class DotdiwTrackerJira < Formula
  desc "Jira Cloud tracker adapter for dotdiw"
  homepage "https://github.com/Adimpression/dotdiw"
  # Checksum computed from the downloaded v6.2.0 tag archive.
  url "https://github.com/Adimpression/dotdiw/archive/refs/tags/v6.2.0.tar.gz"
  sha256 "46957926e7d673aac4fe43da8ecde88183a27e162ae1ef106d5e89e45a03b0e4"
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
