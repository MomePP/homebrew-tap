cask "webhid-for-search" do
  version "0.1.0"
  sha256 "8b834590148430021f0aebce2e124a6547dcdf667997837ebec78d57e22c7f6d"

  url "https://github.com/MomePP/webhid-for-search/releases/download/v#{version}/webhid-for-search-#{version}.zip"
  name "WebHID for Search"
  desc "WebHID for the Search browser: extension and native helper"
  homepage "https://github.com/MomePP/webhid-for-search"

  depends_on macos: :sequoia

  binary "webhid-for-search-host"
  artifact "extension", target: "~/Library/Application Support/WebHID for Search/extension"

  postflight_steps do
    # Ad-hoc signed and not notarized: macOS kills it while quarantined when Homebrew runs it below.
    run "/usr/bin/xattr", args: ["-d", "com.apple.quarantine", "{{HOMEBREW_PREFIX}}/bin/webhid-for-search-host"], must_succeed: false
    run "{{HOMEBREW_PREFIX}}/bin/webhid-for-search-host",
        args:           ["--register"],
        writable_paths: ["Library/Application Support/Chromium", "Library/Application Support/WebHID for Search"],
        writable_base:  :home
  end

  uninstall_preflight_steps do
    run "{{HOMEBREW_PREFIX}}/bin/webhid-for-search-host",
        args:           ["--unregister"],
        must_succeed:   false,
        writable_paths: ["Library/Application Support/Chromium"],
        writable_base:  :home
  end

  uninstall rmdir: "~/Library/Application Support/WebHID for Search"

  caveats <<~EOS
    In Search, open Settings › Extensions › Load Unpacked and choose:
      ~/Library/Application Support/WebHID for Search/extension
    (press ⇧⌘G in the folder picker and paste the path).

    After an upgrade, press Reload on the extension in Search.
    To remove: remove the extension in Search, then
      brew uninstall --cask webhid-for-search
  EOS
end
