cask "filefluss" do
  version "1.5.2"
  sha256 "1f113a9dcb0d4e77b66cce76b017ca1ac303d1520fd47b891345f9a56e2fac6a"

  url "https://github.com/rana-gmbh/filefluss/releases/download/v#{version}/FileFluss-v#{version}.dmg"
  name "FileFluss"
  desc "Dual-panel file manager with multi-cloud support"
  homepage "https://github.com/rana-gmbh/filefluss"

  auto_updates true

  depends_on macos: :sonoma

  app "FileFluss.app"

  zap trash: [
    "~/Library/Application Support/com.rana-gmbh.FileFluss",
    "~/Library/Caches/com.rana-gmbh.FileFluss",
    "~/Library/Preferences/com.rana-gmbh.FileFluss.plist",
  ]
end
