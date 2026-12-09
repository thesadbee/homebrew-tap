cask "trifecta" do
  version "1.1.7"
  sha256 "18038fd57f2eb5d3ec22a43b22dbb35775dddfcaeacefcc3b24cca8388d1947a"

  url "https://github.com/thesadbee/TriFecta/releases/download/v#{version}/TriFecta.pkg"
  name "TriFecta"
  desc "Tri-color grouping Chinese input method based on Rime/Squirrel"
  homepage "https://github.com/thesadbee/TriFecta"

  livecheck do
    url :url
    strategy :github_latest
  end

  conflicts_with cask: "squirrel"
  depends_on macos: :ventura

  pkg "TriFecta.pkg"

  uninstall_preflight do
    squirrel_bin = "/Library/Input Methods/Squirrel.app/Contents/MacOS/Squirrel"
    if File.executable?(squirrel_bin)
      system_command squirrel_bin,
                     args:         ["--disable-input-source"],
                     must_succeed: false,
                     print_stderr: false
    end
  end

  uninstall quit:    [
              "im.rime.inputmethod.Squirrel",
              "im.rime.inputmethod.Squirrel.settings",
            ],
            pkgutil: "im.rime.inputmethod.Squirrel",
            delete:  "/Library/Input Methods/Squirrel.app"

  uninstall_postflight do
    lsreg = "/System/Library/Frameworks/CoreServices.framework/Frameworks/LaunchServices.framework/Support/lsregister"
    if File.executable?(lsreg)
      system_command lsreg,
                     args:         ["-u", "/Library/Input Methods/Squirrel.app"],
                     must_succeed: false,
                     print_stderr: false
      system_command lsreg,
                     args:         ["-u", "/Library/Input Methods/Squirrel.app/Contents/MacOS/TriFectaSettings.app"],
                     must_succeed: false,
                     print_stderr: false
    end
    %w[TextInputMenuAgent TextInputSwitcher SystemUIServer].each do |agent|
      system_command "/usr/bin/killall",
                     args:         [agent],
                     must_succeed: false,
                     print_stderr: false
    end
  end

  zap trash: [
    "~/Library/Caches/im.rime.inputmethod.Squirrel",
    "~/Library/Preferences/im.rime.inputmethod.Squirrel.plist",
    "~/Library/Preferences/im.rime.inputmethod.Squirrel.settings.plist",
    "~/Library/Rime",
  ]

  caveats <<~EOS
    TriFecta installs as "Squirrel / 鼠鬚管" under /Library/Input Methods/Squirrel.app.
    After installation, switch to Squirrel with Control+Space (⌃Space).
    If it does not appear immediately in System Settings → Keyboard → Input Sources, log out and log back in.
  EOS
end
