cask "agenting-hub" do
  version "0.3.0"
  sha256 "cf5ef80de177107040f4628007594f13c71f35057046451afa79292ddba48f7f"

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
