cask "hydra-torrent" do
  version "1.6.2"
  sha256 "695e7d51d37e0f82302d79bc5ca23741b27363b630c481567698833b8ff88883"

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
