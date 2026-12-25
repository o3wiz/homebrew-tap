cask "nox" do
  arch arm: "arm64", intel: "x86_64"

  version "0.9.1"
  sha256 arm:   "bcf048e1d351088702f406031eb2c8d0e60eb167f6c1e81af6564c32bff313de",
         intel: "e17b2ffca6c21eb130feeba816739056564b47c92f1578eef6c372e102c0e3cb"

  url "https://github.com/o3wiz/nox/releases/download/v#{version}/Nox-#{version}-#{arch}.dmg"
  name "Nox"
  desc "Native GPU-accelerated log explorer"
  homepage "https://github.com/o3wiz/nox"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :monterey

  app "Nox.app"
  binary "#{appdir}/Nox.app/Contents/MacOS/nox"

  zap trash: [
    "~/.config/nox",
    "~/Library/Application Support/nox",
  ]

  caveats <<~EOS
    Nox releases are ad-hoc signed (not notarized with an Apple Developer ID).
    If macOS Gatekeeper blocks the first launch, run:
      xattr -cr "#{appdir}/Nox.app"

    Note: The linked 'nox' CLI shares its name with Homebrew's Python 'nox' formula.
    If that formula is installed, Homebrew skips linking the CLI binary and still installs Nox.app.
  EOS
end
