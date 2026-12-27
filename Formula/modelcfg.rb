class Modelcfg < Formula
  desc "Switch models and providers across coding agents"
  homepage "https://github.com/gavinz0228/modelcfg"
  url "https://registry.npmjs.org/modelcfg/-/modelcfg-0.4.1.tgz"
  sha256 "1f5ca81083a74ac91a6df7434609d1e951c9f42d26cb683d0234ab822270b94e"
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
