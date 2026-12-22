cask "ntfy-desktop" do
  version "0.1.1"
  sha256 "366a5ad3f17d28d3e6b7bd00a097118b2c0e8d5f33b159086dddabeccbd8017e"

  url "https://github.com/alaibe/ntfy-desktop/releases/download/v#{version}/ntfy-desktop-#{version}.dmg"
  name "ntfy desktop"
  desc "Menu-bar client for ntfy"
  homepage "https://ntfy-desktop.laibe.cc/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :ventura

  app "ntfy desktop.app"

  zap trash: "~/Library/Application Support/cc.laibe.ntfy-desktop"
end
