cask "remotr" do
  version "1.1.18"
  sha256 "2d6ffb13d65dcb3e0cb7f51746ed049b98f9fac51c51b8a2fa542e2f7595bdfe"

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
