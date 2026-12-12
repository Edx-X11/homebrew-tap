# EDX Quill: made by packaging/stores/make.py in Edx-X11/EDX-Quill after each release. Edit there, not here.
cask "edx-quill" do
  arch arm: "apple-silicon", intel: "intel"

  version "1.0.8"
  sha256 arm:   "a8f284279b92654938e522a2f1fe8216d194a4100645bede71d32bb8c9e95f4d",
         intel: "15e66487d6ed0a5e3212a03a3f7a59091d791a0f8f8a4b1f959b925d5ba6b961"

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
