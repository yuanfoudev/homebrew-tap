class Xiaozhitiao < Formula
  desc "Turn Markdown into image cards, long images, covers and PDF booklets"
  homepage "https://github.com/yuanfoudev/xiaozhitiao"
  url "https://github.com/yuanfoudev/xiaozhitiao/archive/refs/tags/cli-v0.2.0.tar.gz"
  sha256 "92afa78b15d84a8becb34f82d304b1f30c8f9ff9ca058f0d1b83da1c82899c2c"
  license all_of: ["MIT", "OFL-1.1"]

  depends_on :macos
  depends_on "python@3.13"

  def install
    libexec.install "cli", "src"
    (bin/"xiaozhitiao").write <<~SH
      #!/bin/bash
      exec "#{formula_opt_bin("python@3.13")}/python3.13" "#{libexec}/cli/render.py" "$@"
    SH
  end

  def caveats
    <<~EOS
      Drawing needs one Chromium-based browser in Applications:
      Google Chrome, Microsoft Edge, Chromium or EgoLite.
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/xiaozhitiao --version")
    (testpath/"note.md").write "# Hello"
    output = shell_output("EGO_LITE_PATH=/missing #{bin}/xiaozhitiao note.md 2>&1", 1)
    assert_match "Google Chrome", output
  end
end
