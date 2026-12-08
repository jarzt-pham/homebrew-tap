class MenuGolf < Formula
  desc "Tiny 2D golf game in the macOS menu bar"
  homepage "https://github.com/jarzt-pham/golf-menu-bar"
  url "https://github.com/jarzt-pham/golf-menu-bar/archive/refs/tags/v1.1.0.tar.gz"
  sha256 "a498f2cc22f5ebd273ab2ee1af7d0e1b7fe130b5b04816bcf47c9a130389bc8e"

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
