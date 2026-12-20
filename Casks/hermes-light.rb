cask "hermes-light" do
  version "1.0.8"
  sha256 "a2c179065fd45a145920afc38c3e3e76d64e0c39f682bd908f65943d543796ea"

  url "https://github.com/Castor6/hermes-desktop-light/releases/download/v#{version}/HermesLight-v#{version}-arm64-adhoc.zip"
  name "Hermes Light"
  desc "Remote-only desktop client for Hermes Agent"
  homepage "https://github.com/Castor6/hermes-desktop-light"

  depends_on arch: :arm64
  depends_on macos: ">= :ventura"

  app "Hermes Light.app"
end
