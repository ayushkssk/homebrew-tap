class It4bbase < Formula
  desc "Standalone CLI for IT4BBase (Self-hosted BaaS & Sites)"
  homepage "https://base.it4b.in"
  url "https://github.com/ayushkssk/it4bbase-cli/archive/refs/tags/v1.2.4.tar.gz"
  sha256 "a72ce161c52181afabe476440714b06fcaf5b6be283618f1dcd7de85c7ba8b7b"
  license "MIT"

  depends_on "node"

  def install
    libexec.install "bin", "package.json"
    (bin/"it4bbase").write <<~EOS
      #!/bin/bash
      exec "#{Formula["node"].opt_bin}/node" "#{libexec}/bin/it4bbase.mjs" "$@"
    EOS
  end

  test do
    assert_match "it4bbase version", shell_output("#{bin}/it4bbase --version")
  end
end
