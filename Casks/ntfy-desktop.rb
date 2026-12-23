cask "ntfy-desktop" do
  version "0.1.3"
  sha256 "a73442d38bda99183f0ebcf079213ae2e2cc4946942d3285ef8f36e7a373fbfc"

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
