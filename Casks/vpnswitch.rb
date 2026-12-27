cask "vpnswitch" do
  version "1.1.0"
  sha256 "04d7e9101830b8770c91127f762d68affc7c5fcb1c3019c614eb98b5a6dabe86"

  url "https://github.com/cesarnml/vpn-switch/releases/download/v#{version}/VPNSwitch.dmg"
  name "VPNSwitch"
  desc "Menu bar switch between NordVPN and Tailscale"
  homepage "https://vpnswitch.vercel.app/"

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :ventura

  app "VPNSwitch.app"

  uninstall quit: "com.cesar.VPNSwitch"

  zap trash: [
    "~/Library/Caches/com.cesar.VPNSwitch",
    "~/Library/Preferences/com.cesar.VPNSwitch.plist",
  ]
end
