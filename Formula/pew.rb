class Pew < Formula
  desc "Todo list for the terminal"
  homepage "https://github.com/Ivan-Ahumada/homebrew-tap"
  url "https://github.com/Ivan-Ahumada/homebrew-tap/releases/download/v0.5.0/pew-0.5.0.tar.gz"
  sha256 "8bb1f17cffee368573afa25e480f011f12f16e965aa9a3fbafb84fd6fbfeb654"
  license :cannot_represent

  depends_on arch: :arm64
  depends_on macos: :sequoia

  def install
    bin.install "pew"
    pkgshare.install "TERMS.md", "notices"
  end

  test do
    tasks = testpath/"tasks"
    ENV["PEW_HOME"] = tasks
    assert_equal "pew #{version}\n", shell_output("#{bin}/pew --version")
    assert_match "Buy milk", shell_output("#{bin}/pew add Buy milk today")
    assert_match "Buy milk", shell_output("#{bin}/pew ls")
    assert_path_exists tasks/"log.jsonl"
    assert_path_exists pkgshare/"notices/THIRD-PARTY-NOTICES.md"
  end
end
