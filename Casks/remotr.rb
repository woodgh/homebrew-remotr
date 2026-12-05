cask "remotr" do
  version "1.0.99"
  sha256 "cafef696b1e0a23a29a22b2b08c37de11c942dc0779085e4f3e58b4f11b5deff"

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
