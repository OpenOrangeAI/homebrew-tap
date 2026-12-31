class Openorange < Formula
  desc "OpenOrange CLI (oo) for AI agents, Sunports, VMs, models, and billing"
  homepage "https://openorange.ai"
  url "https://github.com/OpenOrangeAI/openorange/releases/download/v1.126.100/oo"
  version "1.126.100"
  sha256 "d5ea60e1104019fff1bee01ec03872eb8da5f6f54da386c9483f59530a704fb7"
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
