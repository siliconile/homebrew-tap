cask "harf" do
  version "0.5.1"
  sha256 "93bd0f5a0e0af08e126665528dac07c4361871680802711d58f6f3a757092a76"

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
