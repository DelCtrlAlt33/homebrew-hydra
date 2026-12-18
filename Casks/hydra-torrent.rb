cask "hydra-torrent" do
  version "1.6.0"
  sha256 "9e835d9207c5a358c0fff793440bff49721b565a630539154b76fcc02bd35c05"

  url "https://github.com/DelCtrlAlt33/hydra-torrent/releases/download/v#{version}/HydraTorrent-mac.dmg",
      verified: "github.com/DelCtrlAlt33/hydra-torrent/"
  name "Hydra Torrent"
  desc "BitTorrent client with a VPN kill switch and Plex and Jellyfin filing"
  homepage "https://hydratorrent.org/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Hydra Torrent.app"

  uninstall quit: "org.hydratorrent.hydra"

  zap trash: [
    "~/Library/Application Support/HydraTorrent",
    "~/Library/Caches/org.hydratorrent.hydra",
    "~/Library/HTTPStorages/org.hydratorrent.hydra",
    "~/Library/Preferences/org.hydratorrent.hydra.plist",
    "~/Library/WebKit/org.hydratorrent.hydra",
  ]
end
