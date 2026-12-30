class Loquat < Formula
  desc "Back up AI conversations and memories to an encrypted local vault"
  homepage "https://github.com/FrancisZamora/loquat"
  url "https://github.com/FrancisZamora/loquat/releases/download/v0.8.3/loquat-0.8.3-macos.tar.gz"
  version "0.8.3"
  sha256 "314c4b7b8e557deec9faaa279fe3ac00b9cd13db551e83cd5084937bd456c462"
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
