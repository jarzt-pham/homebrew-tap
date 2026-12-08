class MenuGolf < Formula
  desc "Tiny 2D golf game in the macOS menu bar"
  homepage "https://github.com/jarzt-pham/golf-menu-bar"
  url "https://github.com/jarzt-pham/golf-menu-bar/archive/refs/tags/v1.0.0.tar.gz"
  sha256 "3d4e2b146f3d90f2dd11514fd1055d35975e2d1e03c48b91fa10928d6f39f2a1"

  depends_on :macos

  def install
    system "./build.sh"
    prefix.install "MenuGolf.app"
    bin.write_exec_script prefix/"MenuGolf.app/Contents/MacOS/MenuGolf"
  end

  def caveats
    <<~EOS
      Start the game:
        open #{opt_prefix}/MenuGolf.app
      To keep it in Applications:
        cp -R #{opt_prefix}/MenuGolf.app /Applications/
    EOS
  end

  test do
    assert_predicate prefix/"MenuGolf.app/Contents/MacOS/MenuGolf", :executable?
  end
end
