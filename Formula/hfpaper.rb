class Hfpaper < Formula
  desc "AI research papers from your terminal — search, read, cite, and explore Hugging Face papers"
  homepage "https://hfpaper.zakelfassi.com"
  version "0.2.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/zakelfassi/hfpaper/releases/download/v0.2.0/hfpaper-darwin-arm64"
      sha256 "e36d7c3680fc792787fd131a9ffd4aa4bc9d548e89793401264e63256f4ca029"
    else
      url "https://github.com/zakelfassi/hfpaper/releases/download/v0.2.0/hfpaper-darwin-amd64"
      sha256 "0e55f9297552a73e49f77a2c5d991267ff46e5532fe50814f42a6206c6655816"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/zakelfassi/hfpaper/releases/download/v0.2.0/hfpaper-linux-arm64"
      sha256 "0184dec38e8179e5079aedd761c1af39ff0426baf9af14893e80f2c31881f484"
    else
      url "https://github.com/zakelfassi/hfpaper/releases/download/v0.2.0/hfpaper-linux-amd64"
      sha256 "777e762c3cac61360d5e1c8e7a9b6b13d26f607fd8f2a08bfe93d963b24cc174"
    end
  end

  def install
    binary = Dir["hfpaper*"].first
    bin.install binary => "hfpaper"
  end

  test do
    assert_match "Hugging Face Papers CLI", shell_output("#{bin}/hfpaper --help")
  end
end
