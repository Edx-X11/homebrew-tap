# EDX Quill: made by packaging/stores/make.py in Edx-X11/EDX-Quill after each release. Edit there, not here.
cask "edx-quill" do
  arch arm: "apple-silicon", intel: "intel"

  version "1.0.9"
  sha256 arm:   "7f44cea16f838790e2785e4fca64e7e3d85fc279cb727a2b2705b4bf3d493f02",
         intel: "1f69cc75cb16684404220b22626b3d48613d0d86f6ffaeb861a2c4d1b466e0fc"

  url "https://github.com/Edx-X11/EDX-Quill/releases/download/v#{version}/EDX-Quill-#{version}-mac-#{arch}.dmg"
  name "EDX Quill"
  desc "Document editor for Word files old and new, text and JSON"
  homepage "https://edx-x11.github.io/EDX-Quill/"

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
