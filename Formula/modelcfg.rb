class Modelcfg < Formula
  desc "Switch models and providers across coding agents"
  homepage "https://github.com/gavinz0228/modelcfg"
  url "https://registry.npmjs.org/modelcfg/-/modelcfg-0.5.0.tgz"
  sha256 "082defaaf8f7ba87dee59ef1f4f67799df164963c49ac975a3b82d276a8f0435"
  license "MIT"

  depends_on "node"

  def install
    # The tarball ships built files; its prepare script needs tools that are not in it.
    system "npm", "install", "-g", "--ignore-scripts", "--prefix", libexec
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
