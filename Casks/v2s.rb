cask "v2s" do
  version "0.3.36"
  sha256 "952eceec6484f2ab091e0db0fac9f099ba529569214adc6b22465d029f604922"

  url "https://github.com/franklioxygen/v2s/releases/download/v#{version}/v2s-#{version}.app.zip"
  name "v2s"
  desc "Live bilingual subtitles for meetings, calls, streams, and videos"
  homepage "https://github.com/franklioxygen/v2s"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :sequoia

  app "v2s.app"

  zap trash: [
    "~/Library/Application Support/v2s",
    "~/Library/Caches/com.franklioxygen.v2s",
    "~/Library/HTTPStorages/com.franklioxygen.v2s",
    "~/Library/Preferences/com.franklioxygen.v2s.plist",
    "~/Library/Saved Application State/com.franklioxygen.v2s.savedState",
  ]
end
