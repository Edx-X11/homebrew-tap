# EDX Quill: made by packaging/stores/make.py in Edx-X11/EDX-Quill after each release. Edit there, not here.
cask "edx-quill" do
  arch arm: "apple-silicon", intel: "intel"

  version "1.0.6"
  sha256 arm:   "458f45d6bdfc9db93578fc3e6e0c77f71ad88e3aff46aac55d211dcf380112c5",
         intel: "c074f40f1a8cb2ecc0b64d4a79d91c96a02e410a21dca40c52692e7195ff02fb"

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
