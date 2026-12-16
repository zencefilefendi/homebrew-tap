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

  zap trash: [
    "~/Library/Application Support/io.github.zencefilefendi.gedik",
    "~/Library/Caches/io.github.zencefilefendi.gedik",
    "~/Library/WebKit/io.github.zencefilefendi.gedik",
  ]

  caveats <<~EOS
    Gedik is not notarized yet. If macOS refuses to open it, run:
      xattr -dr com.apple.quarantine "#{appdir}/Gedik.app"
  EOS
end
