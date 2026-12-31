class Modelcfg < Formula
  desc "Switch models and providers across coding agents"
  homepage "https://github.com/gavinz0228/modelcfg"
  url "https://registry.npmjs.org/modelcfg/-/modelcfg-0.4.2.tgz"
  sha256 "989d7fc9343612036a5544c4b5e6d89f123fef2658ad3ac6aa7686990d41f471"
  license "MIT"

  depends_on "node"

  def install
    system "npm", "install", "-g", "--prefix", libexec
    # npm symlinks the root package back to the (temp) build dir — materialize it
    pkg = libexec/"lib/node_modules/modelcfg"
    pkg.unlink if pkg.symlink?
    pkg.install Dir[buildpath/"*"]
    bin.install_symlink libexec/"bin/modelcfg"
  end

  test do
    assert_match "modelcfg", shell_output("#{bin}/modelcfg help")
  end
end
