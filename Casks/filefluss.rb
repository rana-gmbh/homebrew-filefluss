cask "filefluss" do
  version "1.8.0"
  sha256 "f63f4ddd4cf56b7ddfce98f2e9ce600319fbd20b6de5f24c8f5e8488dba0602a"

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
