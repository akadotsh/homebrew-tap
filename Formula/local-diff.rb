class LocalDiff < Formula
  desc "Graphical Git diff reviewer for any shell or coding agent"
  homepage "https://github.com/akadotsh/local-diff"
  url "https://github.com/akadotsh/local-diff/releases/download/v0.1.7/local-diff-darwin-arm64.tar.gz"
  sha256 "a271a6e333ca06d98622175429570876864e8d4d6c0cefb69db9ab023584b8a0"
  license "MIT"

  depends_on arch: :arm64
  depends_on macos: :sonoma

  def install
    libexec.install %w[
      local-diff
      dist
      hosts
      node_modules
      package.json
      local-diff.lua
      LICENSE
      THIRD_PARTY_NOTICES
      skills
    ]
    chmod 0755, libexec/"local-diff"
    bin.install_symlink libexec/"local-diff"

    # Keep the prebuilt Electron.app bundle out of Homebrew's Mach-O linkage rewrite,
    # which cannot rewrite Electron's libffmpeg.dylib header and would break its layout.
    electron_dir = libexec/"node_modules/@zenbu-labs/pixel/electron/dist"
    if (electron_dir/"Electron.app").exist?
      system "tar", "-cf", electron_dir/"Electron.app.tar", "-C", electron_dir, "Electron.app"
      rm_r electron_dir/"Electron.app"
    end
  end

  post_install_steps do
    if_path_exists "node_modules/@zenbu-labs/pixel/electron/dist/Electron.app.tar", base: :libexec do
      run "/usr/bin/tar",
          args:           ["-xf", "Electron.app.tar"],
          chdir:          "{{libexec}}/node_modules/@zenbu-labs/pixel/electron/dist",
          writable_paths: ["node_modules/@zenbu-labs/pixel/electron/dist"],
          writable_base:  :libexec
      remove "node_modules/@zenbu-labs/pixel/electron/dist/Electron.app.tar", base: :libexec
    end
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/local-diff --version").strip
  end
end
