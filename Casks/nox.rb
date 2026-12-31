cask "nox" do
  arch arm: "arm64", intel: "x86_64"

  version "0.9.3"
  sha256 arm:   "947492b5042126cab832901a6d28b67739c14e2adf85be1fd3707b29293f7d69",
         intel: "2f947e6e57565b914fd392e41b153033fa3ad04dbf6690e043b5df7d9b1e4bd6"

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
