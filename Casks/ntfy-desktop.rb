cask "ntfy-desktop" do
  version "0.1.5"
  sha256 "95f948b3c471378b8ed31b416c4533eecf5a6bfa97b382533727b6f15aa39d43"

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
  binary "#{appdir}/ntfy desktop.app/Contents/MacOS/ntfy-desktop"

  zap trash: "~/Library/Application Support/cc.laibe.ntfy-desktop"
end
