class Openorange < Formula
  desc "OpenOrange CLI (oo) for AI agents, Sunports, VMs, models, and billing"
  homepage "https://openorange.ai"
  url "https://github.com/OpenOrangeAI/openorange/releases/download/v1.126.118/oo"
  version "1.126.118"
  sha256 "928dc3fa15720ed5a1227d2a8a4a41fba3de4883311debe5b1188d4eed0aba9b"
  license :cannot_represent

  depends_on "python@3.13"

  def install
    libexec.install "oo" => "oo.pyz"
    (bin/"oo").write <<~SH
      #!/bin/sh
      export OO_AUTO_UPDATE="${OO_AUTO_UPDATE:-0}"
      exec "#{Formula["python@3.13"].opt_bin}/python3.13" "#{libexec}/oo.pyz" "$@"
    SH
    bin.install_symlink "oo" => "openorange"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/oo --version")
  end
end
