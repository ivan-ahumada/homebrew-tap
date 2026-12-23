class Manana < Formula
  desc "Todo list for the terminal"
  homepage "https://github.com/Ivan-Ahumada/homebrew-tap"
  url "https://github.com/Ivan-Ahumada/homebrew-tap/releases/download/v0.1.0/manana-0.1.0.tar.gz"
  sha256 "222f285ff81fad3a8d04306349e4c0c42e45e6b15cc20e3f499ca4a577acc2b4"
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
