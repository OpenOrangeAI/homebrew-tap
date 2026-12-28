class Openorange < Formula
  desc "OpenOrange CLI (oo) for AI agents, Sunports, VMs, models, and billing"
  homepage "https://openorange.ai"
  url "https://github.com/OpenOrangeAI/openorange/releases/download/v1.126.64/oo"
  version "1.126.64"
  sha256 "65ba6b53b7acc83ee6ab8194c6f603939ea57d13fc5ea2fcf7f156e866486dcc"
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
