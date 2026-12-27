class Apkrs < Formula
  desc "Fast, full-featured pure-Rust tool for decoding and rebuilding Android APK files"
  homepage "https://github.com/o3wiz/apkrs"
  version "0.1.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/o3wiz/apkrs/releases/download/v#{version}/apkrs-v#{version}-aarch64-apple-darwin.tar.gz"
      sha256 "0825d586622bdff22d172ccb9c2caa2e41869abaafed3c0d7d3511ffaf1ed7da"
    end

    on_intel do
      url "https://github.com/o3wiz/apkrs/releases/download/v#{version}/apkrs-v#{version}-x86_64-apple-darwin.tar.gz"
      sha256 "ccdf5abe6d70b24e014a4de9c6ae0e07be3df07c1c6ef7f829c7dff07879fc92"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/o3wiz/apkrs/releases/download/v#{version}/apkrs-v#{version}-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "a49f9a5519f2be5980bd88265fdab0f98ad79c1cd8dfc2bcdd280db5d8a5f7f0"
    end
  end

  def install
    bin.install "apkrs"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/apkrs --version")
  end
end
