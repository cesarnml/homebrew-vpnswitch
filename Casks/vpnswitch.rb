cask "vpnswitch" do
  version "1.0.0"
  sha256 "716b50a80fe412b253159bfefecb098e380cb167354f35cfbc09b449d168902d"

  url "https://github.com/cesarnml/vpn-switch/releases/download/v#{version}/VPNSwitch.zip"
  name "VPNSwitch"
  desc "Menu bar switch between NordVPN and Tailscale"
  homepage "https://vpnswitch.vercel.app/"

  depends_on arch: :arm64
  depends_on macos: :ventura

  app "VPNSwitch.app"

  uninstall quit: "com.cesar.VPNSwitch"
end
