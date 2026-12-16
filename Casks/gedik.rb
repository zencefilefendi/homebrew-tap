cask "gedik" do
  version "0.4.0"
  sha256 "bad51875f7b2f2caefb476b5e8bf7ad51c058948b24ddb2dd0ae7d0e10db3752"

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
