cask "sankore" do
  version "1.4"
  sha256 "7e41a4bfc5f81cfba87fee960262b18160d9ab5b97386da42042190557a66add"

  url "https://dl.sankoreapp.com/Sankore-#{version}.dmg"
  name "Sankore"
  desc "Local-first document to Markdown converter"
  homepage "https://sankoreapp.com/"

  livecheck do
    url "https://sankoreapp.com/version.json"
    strategy :json do |json|
      json["latest_version"]
    end
  end

  depends_on macos: :sequoia

  app "Sankore.app"

  zap trash: [
    "~/Library/Application Support/Sankore",
    "~/Library/Caches/com.directiveinsights.sankore",
    "~/Library/Logs/sankore.log",
    "~/Library/Preferences/com.directiveinsights.sankore.plist",
    "~/Sankore/.ui_prefs.json",
    "~/Sankore/.update_cache.json",
  ]
end
