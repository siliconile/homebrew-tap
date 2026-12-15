cask "harf" do
  version "0.6.0"
  sha256 "6d27e5be681117cf66ee7770ed627c8f0713a4b451104f1139d5b648ee7571a5"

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
