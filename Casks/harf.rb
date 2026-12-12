cask "harf" do
  version "0.5.2"
  sha256 "18f1635c5ce9227c0333f6853d8fd31515793326fe9dd17cb403a3fc1af3672d"

  arch arm: "arm64"

  url "https://github.com/siliconile/Harf/releases/download/v#{version}/Harf-#{version}-macOS-#{arch}.zip"
  name "Harf"
  desc "Native macOS terminal with Arabic shaping and bidirectional text"
  homepage "https://github.com/siliconile/Harf"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64, macos: :sonoma

  app "Harf.app"

  # Harf is ad-hoc signed. Clear quarantine only on the checksum-verified app.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/Harf.app"]
  end

  uninstall quit: "com.siliconile.harf"
end
