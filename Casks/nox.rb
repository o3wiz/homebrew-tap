cask "nox" do
  arch arm: "arm64", intel: "x86_64"

  version "0.8.0"
  sha256 arm:   "04e0e631f6e24ee063e1caa2f84e85a8609c7b200c0706f51ca817819c4969dd",
         intel: "764a289e91187f33a520825b506d1f1783e28f1b2231a51fda49a83fb798831b"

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
