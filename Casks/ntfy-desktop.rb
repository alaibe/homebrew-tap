cask "ntfy-desktop" do
  version "0.1.4"
  sha256 "e6a8c846bac20b4dbffebffe4ebf71bf381044165b13281c063731dfc69cedf0"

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
