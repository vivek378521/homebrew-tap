cask "agenting-desk" do
  arch arm: "arm64", intel: "x86_64"

  version "1.44.0"
  sha256 arm:   "2b8098f311600d548b9fa56ac759d90cfcbe9331b02a548efb0149e38f1cdf0d",
         intel: "050bd9df317976048620022498859ad9dc30d96e4cfb1174751048a4ce0566a8"

  url "https://github.com/vivek378521/agenting-desk/releases/download/v#{version}/AgentingDesk-macOS-#{arch}.zip"
  name "Agenting Desk"
  desc "Local workspace for coding agents, project activity and usage reports"
  homepage "https://agenting.tech/desk"

  app "AgentingDesk.app", target: "Agenting Desk.app"
end
