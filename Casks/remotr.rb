cask "remotr" do
  version "1.1.26"
  sha256 "e1a63edb58c7f271d29b4bc80811f108d0ba8820cee1f366e3cf0e1dec4c1b57"

  url "https://download.ducky.build/p/62810754-7260-44e3-b3e1-3b67d378bb1b/Remotr-v#{version}.dmg"
  name "Remotr"
  desc "Remote desktop server using RDP"
  homepage "https://remotr.app/"

  livecheck do
    url "https://remotr.app/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: :ventura

  app "Remotr.app"
end
