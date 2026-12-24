class Modelcfg < Formula
  desc "Switch the LLM provider/model for all your coding agents (pi, Codex CLI, OpenCode, Hermes, Claude Code, OpenClaw)"
  homepage "https://github.com/gavinz0228/modelcfg"
  url "https://registry.npmjs.org/modelcfg/-/modelcfg-0.1.0.tgz"
  sha256 "23ea4257d5275c6c82f78ec9715d0bd2d58b69c7bbfc4c723fbe2e7a8013aaac"
  license "MIT"

  depends_on "node"

  def install
    system "npm", "install", "-g", "--prefix", libexec
    %w[modelcfg llms llm-switcher].each do |name|
      bin.install_symlink libexec/"bin/#{name}"
    end
  end

  test do
    assert_match "modelcfg", shell_output("#{bin}/modelcfg help")
  end
end
