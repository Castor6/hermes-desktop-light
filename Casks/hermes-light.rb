cask "hermes-light" do
  version "1.0.7"
  sha256 "42b1488cae4202c668c406bc43afea21a0d6dcf76bbf1958057a4a308c708095"

  url "https://github.com/Castor6/hermes-desktop-light/releases/download/v#{version}/HermesLight-v#{version}-arm64-adhoc.zip"
  name "Hermes Light"
  desc "Remote-only desktop client for Hermes Agent"
  homepage "https://github.com/Castor6/hermes-desktop-light"

  depends_on arch: :arm64
  depends_on macos: ">= :ventura"

  app "Hermes Light.app"
end
