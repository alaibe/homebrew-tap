cask "ntfy-desktop" do
  version "0.1.6"
  sha256 "5a04b598ba92b7d404a6c4d7ea256cdbccc124ae08c0caa38a7f778f825b605b"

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
