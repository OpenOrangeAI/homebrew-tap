class Openorange < Formula
  desc "OpenOrange CLI (oo) for AI agents, Sunports, VMs, models, and billing"
  homepage "https://openorange.ai"
  url "https://github.com/OpenOrangeAI/openorange/releases/download/v1.126.46/oo"
  version "1.126.46"
  sha256 "9af13e618fd88287c01ec52d17621bc85d0c89c2162d4251f8af967709ca8ec9"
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
