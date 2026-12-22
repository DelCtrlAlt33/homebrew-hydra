cask "hydra-torrent" do
  version "1.6.3"
  sha256 "6fa0b82715ff28ffa0b42a7c482d3b074ed8aaeccf8f8caad8085e84adfa4a78"

  url "https://github.com/DelCtrlAlt33/hydra-torrent/releases/download/v#{version}/HydraTorrent-mac.dmg"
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
