cask "remotr" do
  version "1.1.11"
  sha256 "d1bfeb3baa960dad11d52848e8ed1ce5513507bedaf708d7936d8a67b041acce"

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
