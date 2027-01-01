# EDX Quill: made by packaging/stores/make.py in Edx-X11/EDX-Quill after each release. Edit there, not here.
cask "edx-quill" do
  arch arm: "apple-silicon", intel: "intel"

  version "1.1.19"
  sha256 arm:   "bbc87bafbf2a2cffd1577a7d7a0d88c16f950f4f988ff676e2f8185aa892016c",
         intel: "6d2855691407f7b84c1e247775c55efb72f45fa0bfc2ad567338f36238cbc808"

  url "https://github.com/Edx-X11/EDX-Quill/releases/download/v#{version}/EDX-Quill-#{version}-mac-#{arch}.dmg"
  name "EDX Quill"
  desc "Document editor for Word files old and new, text and JSON"
  homepage "https://quill.etworks.xyz/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :big_sur

  app "EDX Quill.app"

  # EDX Quill isn't signed with a paid Apple Developer ID, so without this macOS asks before its first start
  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/EDX Quill.app"]
  end

  zap trash: "~/Library/Application Support/EDX Quill"
end
