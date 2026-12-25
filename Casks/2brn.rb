cask "2brn" do
  version "0.4.1"
  sha256 "aefc0fa3af6f8557a1c8ca5603445291bd27af2b804c10914a91c36bdfe7c504"

  url "https://github.com/SasidharanGS/2brn/releases/download/v#{version}/2brn-#{version}-arm64.dmg"
  name "2brn"
  desc "Local timeline, journal and searchable memory of what's on your screen"
  homepage "https://github.com/SasidharanGS/2brn"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :ventura

  app "2brn.app"

  uninstall quit: "com.2brn.app"

  zap trash: [
    "~/Library/Application Support/2brn",
    "~/Library/Preferences/com.2brn.app.plist",
  ]

  caveats <<~EOS
    The first time you open 2brn, macOS says it can't verify the developer, because
    Apple hasn't notarized it. Go to System Settings > Privacy & Security, scroll
    down and click "Open Anyway" next to the 2brn message.

    Uninstalling keeps your data, which is in ~/.2brn. To delete it, use
    Settings > Data > Delete all my data in 2brn first.
  EOS
end
