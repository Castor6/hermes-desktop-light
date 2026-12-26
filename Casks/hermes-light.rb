cask "hermes-light" do
  version "1.1.1"
  sha256 "fd3ff34d40a593220a95d15da587f1a1b259de91e37f2821ab647a5ed109bfdf"

  url "https://github.com/Castor6/hermes-desktop-light/releases/download/v#{version}/HermesLight-v#{version}-arm64-adhoc.zip"
  name "Hermes Light"
  desc "Remote-only desktop client for Hermes Agent"
  homepage "https://github.com/Castor6/hermes-desktop-light"

  depends_on arch: :arm64
  depends_on macos: ">= :ventura"

  app "Hermes Light.app"
end
