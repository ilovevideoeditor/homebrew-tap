require "language/node"

class Ilovevideoeditor < Formula
  desc "Render videos from VideoJSON specs in your terminal or CI"
  homepage "https://ilovevideoeditor.com"
  url "https://registry.npmjs.org/ilovevideoeditor/-/ilovevideoeditor-1.0.0.tgz"
  sha256 "af5e0ef151771b8a72da5c170fd7db9573ce138973b7f39bf1ec4bec753190e9"
  license "MIT"

  depends_on "node"

  def install
    system "npm", "install", *Language::Node.std_npm_install_args(libexec)
    bin.install_symlink Dir[libexec/"bin/*"]
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ilovevideoeditor version")
  end
end
