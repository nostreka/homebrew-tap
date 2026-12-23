cask "nostreka" do
  version "0.1.0-alpha.36,0.1a36"
  sha256 "9179f46979e0494c2867b43e652ea32c8853e1c39b74183144efcce4ceb6e8a9"

  url "https://github.com/nostreka/nostreka/releases/download/v#{version.csv.first}/nostreka-#{version.csv.second}-darwin-arm64.dmg"
  name "Nostreka"
  desc "Desktop browser for working with coding agents"
  homepage "https://nostreka.com/"

  livecheck do
    url "https://raw.githubusercontent.com/nostreka/nostreka/browser-updates/updates/browser/Darwin_aarch64-gcc3/nostreka/update.xml"
    strategy :xml do |xml|
      xml.get_elements("//update").filter_map do |item|
        app_version = item.attributes["appVersion"]
        patch_url = item.elements["patch"]&.attributes&.[]("URL")
        tag = patch_url&.[](%r{/download/v([^/]+)/}, 1)
        next if tag.blank? || app_version.blank?

        "#{tag},#{app_version}"
      end
    end
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on :macos

  app "Nostreka.app"
  command_wrapper "nostreka",
                  executable: "#{appdir}/Nostreka.app/Contents/MacOS/nostreka"

  uninstall quit: "org.nostreka.browser.nostreka"

  zap trash: [
        "~/Library/Application Support/nostreka",
        "~/Library/Caches/Mozilla/updates/Applications/Nostreka",
        "~/Library/Caches/nostreka",
        "~/Library/Preferences/org.nostreka.browser.nostreka.plist",
        "~/Library/Saved Application State/org.nostreka.browser.nostreka.savedState",
      ],
      rmdir: "~/Library/Caches/Mozilla"
end
