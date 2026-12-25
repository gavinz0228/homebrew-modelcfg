class Modelcfg < Formula
  desc "Switch the LLM provider/model for all your coding agents (pi, Codex CLI, OpenCode, Hermes, Claude Code, OpenClaw)"
  homepage "https://github.com/gavinz0228/modelcfg"
  url "https://registry.npmjs.org/modelcfg/-/modelcfg-0.1.6.tgz"
  sha256 "fa0c326bff36c77f52bc3377bd422ca6ae3085c2d617193b476f2ff62cbfc640"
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
