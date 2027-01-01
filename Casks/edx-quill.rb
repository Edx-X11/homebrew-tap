# EDX Quill: made by packaging/stores/make.py in Edx-X11/EDX-Quill after each release. Edit there, not here.
cask "edx-quill" do
  arch arm: "apple-silicon", intel: "intel"

  version "1.1.16"
  sha256 arm:   "b47697e5059fb7923eb266d36013df598646adc72620478111bbbf5051bb9f21",
         intel: "b9493eda3fd0ebb5d42653b4d5c0ebe0caab0a880621f31e47e7d359ea5d624d"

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
