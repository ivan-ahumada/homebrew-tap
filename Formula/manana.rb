class Manana < Formula
  desc "Todo list for the terminal"
  homepage "https://github.com/Ivan-Ahumada/homebrew-tap"
  url "https://github.com/Ivan-Ahumada/homebrew-tap/releases/download/v0.3.0/manana-0.3.0.tar.gz"
  sha256 "aa2ee6a2159d618762f04e7dc8b398e779dd3717227d823333f5ed9823d89a60"
  license :cannot_represent

  depends_on arch: :arm64
  depends_on macos: :sequoia

  def install
    bin.install "ma"
    bin.install_symlink "ma" => "manana"
    pkgshare.install "TERMS.md", "notices"
  end

  test do
    tasks = testpath/"tasks"
    ENV["MA_HOME"] = tasks
    assert_equal "Mañana #{version}\n", shell_output("#{bin}/ma --version")
    assert_match "Buy milk", shell_output("#{bin}/ma add Buy milk today")
    assert_match "Buy milk", shell_output("#{bin}/manana ls")
    assert_path_exists tasks/"log.jsonl"
    assert_path_exists pkgshare/"notices/THIRD-PARTY-NOTICES.md"
  end
end
