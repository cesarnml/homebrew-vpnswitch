cask "vpnswitch" do
  version "1.2.0"
  sha256 "2291df048a6b0f5ea400882bb4e5c1a3da4f67a39da0dd90d136a42dcfe6500e"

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
