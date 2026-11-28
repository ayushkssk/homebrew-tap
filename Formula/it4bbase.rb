class It4bbase < Formula
  desc "Standalone CLI for IT4BBase (Self-hosted BaaS & Sites)"
  homepage "https://base.it4b.in"
  url "https://github.com/ayushkssk/it4bbase-cli/archive/refs/tags/v1.1.0.tar.gz"
  sha256 "cdfcb80eee9cc61b0846a6926b14bafb736b0ff37afaa408efebb41600902a5a"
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
