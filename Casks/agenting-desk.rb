cask "agenting-desk" do
  arch arm: "arm64", intel: "x86_64"

  version "1.45.0"
  sha256 arm:   "fb63aee438492bc1fd2a997473f5093b09a589169e2521442411551a2a6bad8b",
         intel: "6c80e2bb96be0a635929942193ec76a476af216e81fee9829f8aa08d827df26e"

  url "https://github.com/vivek378521/agenting-desk/releases/download/v#{version}/AgentingDesk-macOS-#{arch}.zip"
  name "Agenting Desk"
  desc "Local workspace for coding agents, project activity and usage reports"
  homepage "https://agenting.tech/desk"

  app "AgentingDesk.app", target: "Agenting Desk.app"
end
