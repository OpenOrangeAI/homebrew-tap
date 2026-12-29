class Openorange < Formula
  desc "OpenOrange CLI (oo) for AI agents, Sunports, VMs, models, and billing"
  homepage "https://openorange.ai"
  url "https://github.com/OpenOrangeAI/openorange/releases/download/v1.126.72/oo"
  version "1.126.72"
  sha256 "571815f885731e4c0245853bae607f492887d851393e88d41fd2301d19d78780"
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
