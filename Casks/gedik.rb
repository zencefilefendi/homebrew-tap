cask "gedik" do
  version "0.6.0"
  sha256 "5b91f54992cf38cffcb13d8f30e27a177479e0c00f7f78d7fbcbb7cd881cec26"

  url "https://github.com/zencefilefendi/gedik/releases/download/v#{version}/Gedik_#{version}_universal.dmg"
  name "Gedik"
  desc "Offline library of public vulnerabilities, exploits and patches"
  homepage "https://github.com/zencefilefendi/gedik"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on :macos

  app "Gedik.app"
  binary "#{appdir}/Gedik.app/Contents/MacOS/gedik"

  # Gedik is ad-hoc signed, not notarized: macOS kills a quarantined copy
  # without a word (the gedik command exits 137). Clear the quarantine flag
  # of this download in the staged copy, before it is moved into place.
  preflight_steps do
    run "/usr/bin/xattr",
        args:  ["-dr", "com.apple.quarantine", "Gedik.app"],
        chdir: "."
  end

  zap trash: [
    "~/Library/Application Support/io.github.zencefilefendi.gedik",
    "~/Library/Caches/io.github.zencefilefendi.gedik",
    "~/Library/WebKit/io.github.zencefilefendi.gedik",
  ]

  caveats <<~EOS
    Gedik is not notarized by Apple yet; this cask clears the quarantine flag
    on install so it opens normally. Source and builds:
      https://github.com/zencefilefendi/gedik
  EOS
end
