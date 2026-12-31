class AgentingHub < Formula
  desc "Manage MCP servers, skills and plugins across AI coding tools on macOS"
  homepage "https://agenting.tech/hub"
  url "https://github.com/vivek378521/agenting-hub/archive/refs/tags/v0.4.0.tar.gz"
  sha256 "3336d4a3418eb402c0715458b772bc96148cd412e38fadaccb91ff5f78db9a12"

  depends_on "uv" => :build
  depends_on :macos
  depends_on "python@3.14"

  allow_network_access! :build

  def install
    ENV["UV_PROJECT_ENVIRONMENT"] = libexec
    ENV["UV_CACHE_DIR"] = buildpath/".uv-cache"
    ENV["UV_PYTHON_DOWNLOADS"] = "never"
    system "uv", "sync", "--frozen", "--no-dev", "--no-editable",
           "--python", Formula["python@3.14"].opt_bin/"python3.14"
    bin.install_symlink libexec/"bin/agenting-hub"

    # Use the stable opt path so the launcher survives upgrades.
    script = <<~APPLESCRIPT
      do shell script "export PATH=$HOME/.local/bin:#{HOMEBREW_PREFIX}/bin:/usr/local/bin:$PATH; #{opt_bin}/agenting-hub </dev/null >/dev/null 2>&1 &"
    APPLESCRIPT
    system "/usr/bin/osacompile", "-o", prefix/"Agenting Hub.app", "-e", script
  end

  def caveats
    <<~EOS
      Run agenting-hub to open the desktop app.
      To add the launcher to Finder, run:
        mkdir -p ~/Applications
        ln -s "#{opt_prefix}/Agenting Hub.app" ~/Applications/
    EOS
  end

  test do
    assert_predicate bin/"agenting-hub", :executable?
    assert_predicate prefix/"Agenting Hub.app/Contents/Info.plist", :file?
    system libexec/"bin/python", "-I", "-c", <<~PYTHON
      import agenting_hub.usage, agenting_hub.extensions, agenting_hub.probe, webview
      from importlib.resources import files
      from importlib.metadata import version
      assert version("agenting-hub") == "#{version}"
      assert all((files("agenting_hub") / name).is_file() for name in ("ui.js", "index.html"))
    PYTHON
  end
end
