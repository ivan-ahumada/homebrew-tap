class Pew < Formula
  desc "Todo list for the terminal"
  homepage "https://github.com/Ivan-Ahumada/homebrew-tap"
  url "https://github.com/Ivan-Ahumada/homebrew-tap/releases/download/v0.5.1/pew-0.5.1.tar.gz"
  sha256 "13c28fe02cfe1c8b18ac4e2621ffeb8450a32bce0c8c14c89e1f6e9a92c41066"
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
