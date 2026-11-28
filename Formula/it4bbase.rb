class It4bbase < Formula
  desc "Standalone CLI for IT4BBase (Self-hosted BaaS & Sites)"
  homepage "https://base.it4b.in"
  url "https://github.com/ayushkssk/it4bbase-cli/archive/refs/tags/v1.2.2.tar.gz"
  sha256 "d41be1a71bf1ee85295e798d5ec548a7b45807a18990636a6dc3c986998115b9"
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
