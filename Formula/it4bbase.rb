class It4bbase < Formula
  desc "Standalone CLI for IT4BBase (Self-hosted BaaS & Sites)"
  homepage "https://base.it4b.in"
  url "https://github.com/ayushkssk/it4bbase-cli/archive/refs/tags/v1.0.0.tar.gz"
  sha256 "cbc09407bb17227e71d68332e37d9ba078804950a5851a6bbb049e60649c112c"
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
