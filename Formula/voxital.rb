class Voxital < Formula
  desc "Local push-to-talk dictation from your terminal"
  homepage "https://github.com/akadotsh/voxital"
  url "https://github.com/akadotsh/voxital/releases/download/v0.1.0/voxital-v0.1.0-aarch64-apple-darwin.tar.gz"
  sha256 "e476dc255d85949e7253a5a54d5d5dd301a397e9c5a4117303072461bde66816"
  license "MIT"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "voxital"
  end

  def caveats
    <<~EOS
      Run `voxital setup` to configure your hold key, microphone, sounds, and download the model.
      Then start the background push-to-talk service with:
        voxital start
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/voxital --version")
  end
end
