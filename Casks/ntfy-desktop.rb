cask "ntfy-desktop" do
  version "0.1.0"
  sha256 "9619b35a8e1dda97dd72d2424c2189429c89ab6e0fc234a2aa56f2fc7060f372"

  url "https://github.com/alaibe/ntfy-desktop/releases/download/v#{version}/ntfy-desktop-#{version}.dmg"
  name "ntfy desktop"
  desc "Menu-bar client for ntfy"
  homepage "https://ntfy-desktop.laibe.cc/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: ">= :ventura"

  app "ntfy desktop.app"

  zap trash: "~/Library/Application Support/cc.laibe.ntfy-desktop"
end
