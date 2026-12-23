cask "ntfy-desktop" do
  version "0.1.2"
  sha256 "2e2e1cf769fbbb7dba4e0c84cde297785c177ff5df5e16c4772a49db15cbefca"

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
