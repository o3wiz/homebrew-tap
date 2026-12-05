cask "nox" do
  arch arm: "arm64", intel: "x86_64"

  version "0.7.3"
  sha256 arm:   "ccf6d2f438fba23d554f653a5ce6acb5d5d0260bfbd883c0386b3a97881de5ca",
         intel: "46d98884af54a8b77c1e472193744e3d8505ea3fbebee5e0b9cbee35acfccd6a"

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
