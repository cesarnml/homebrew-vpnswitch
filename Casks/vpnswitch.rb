cask "vpnswitch" do
  version "0.3.2"
  sha256 "b46abe42b4aed3d5bf18ed29893830d47c430d26044e7a4d7f49a56de2920eca"

  url "https://github.com/cesarnml/vpn-switch/releases/download/v#{version}/VPNSwitch.zip",
      verified: "github.com/cesarnml/vpn-switch/"
  name "VPNSwitch"
  desc "Menu bar switch between NordVPN and Tailscale"
  homepage "https://vpnswitch.vercel.app/"

  depends_on arch: :arm64
  depends_on macos: :ventura

  app "VPNSwitch.app"

  uninstall quit: "com.cesar.VPNSwitch"
end
