cask "agenting-hub" do
  version "0.2.1"
  sha256 "e6dbb680b0ef81823e8edc5e9c6e07dfc8e4ec2756f962e882c160a725ced158"

  url "https://github.com/vivek378521/agenting-hub/archive/refs/tags/v#{version}.tar.gz"
  name "Agenting Hub"
  desc "Desktop extension manager for Codex, Claude Code and Cursor"
  homepage "https://agenting.tech/hub"

  depends_on formula: "vivek378521/tap/agenting-hub"

  # The formula builds a launcher locally with the correct Homebrew opt path.
  preflight_steps do
    copy "{{HOMEBREW_PREFIX}}/opt/agenting-hub/Agenting Hub.app", "Agenting Hub.app", recursive: true
  end

  app "Agenting Hub.app"
end
