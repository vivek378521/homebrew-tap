cask "agenting-hub" do
  version "0.4.0"
  sha256 "3336d4a3418eb402c0715458b772bc96148cd412e38fadaccb91ff5f78db9a12"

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
