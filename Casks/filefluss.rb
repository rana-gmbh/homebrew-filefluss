cask "filefluss" do
  version "1.6"
  sha256 "79b5b8fad81e0220ef259cb764ef9b954276bfbbecd50ab9473a459dd09d6a9c"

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
