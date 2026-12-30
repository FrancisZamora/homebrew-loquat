class Loquat < Formula
  desc "Back up AI conversations and memories to an encrypted local vault"
  homepage "https://github.com/FrancisZamora/loquat"
  url "https://github.com/FrancisZamora/loquat/releases/download/v0.8.0/loquat-0.8.0-macos.tar.gz"
  version "0.8.0"
  sha256 "37c0d3f97513b0f3d248a86e058b09e1947ca0efc05caa9ce59018cfdd452577"
  license "MIT"

  depends_on :macos
  depends_on "python@3.13"

  def install
    python = Formula["python@3.13"].opt_bin/"python3.13"
    system python, "-m", "venv", libexec/"runtime"
    system libexec/"runtime/bin/python", "-m", "pip", "install", "--no-index",
           "--find-links=wheels", "pycryptodomex==3.24.2"
    libexec.install "loquat.py", "extension"
    (bin/"loquat").write <<~SCRIPT
      #!/bin/sh
      exec "#{libexec}/runtime/bin/python" -I "#{libexec}/loquat.py" "$@"
    SCRIPT
  end

  test do
    ENV["LOQUAT_KEY_DIR"] = (testpath/"keys").to_s
    (testpath/".loquat/inbox/note.md").write "Prefer metric units."
    system bin/"loquat", "backup", "--local-only"
    system bin/"loquat", "verify"
    system bin/"loquat", "restore", testpath/"out"
    assert_equal "Prefer metric units.", (testpath/"out/inbox/note.md").read
  end
end
