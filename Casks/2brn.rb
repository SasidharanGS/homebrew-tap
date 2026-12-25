cask "2brn" do
  version "0.3.0"
  sha256 "59f31dba80b1316b086e11f66df032c0fddbec8cfc1cc5c8c9e754a8b5ad4872"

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
