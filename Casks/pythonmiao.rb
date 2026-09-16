cask "pythonmiao" do
  version "1.7-1"
  sha256 "916de627d2ac9d665d3eab061173f0b2c75b8978b2a58bb3a3b05e0f1638f9a6"

  url "https://gitcode.com/allwefantasy11/winclaw/releases/download/pythonmiao-v#{version}/PythonMiao-#{version}-arm64.dmg",
      verified: "gitcode.com/allwefantasy11/winclaw/"
  name "PythonMiao"
  desc "Native Auto-Coder desktop client"
  homepage "https://gitcode.com/allwefantasy11/winclaw"

  livecheck do
    url "https://gitcode.com/allwefantasy11/winclaw/releases"
    regex(/pythonmiao[._-]v?(\d+(?:[.-]\d+)+)/i)
    strategy :page_match
  end

  depends_on arch: :arm64
  depends_on macos: :ventura

  app "PythonMiao.app"

  zap trash: [
    "~/Library/Application Support/com.allwefantasy.AutoCoderDesktop",
    "~/Library/Caches/com.allwefantasy.AutoCoderDesktop",
    "~/Library/HTTPStorages/com.allwefantasy.AutoCoderDesktop",
    "~/Library/Logs/com.allwefantasy.AutoCoderDesktop",
    "~/Library/Preferences/com.allwefantasy.AutoCoderDesktop.plist",
    "~/Library/Saved Application State/com.allwefantasy.AutoCoderDesktop.savedState",
  ]
end
