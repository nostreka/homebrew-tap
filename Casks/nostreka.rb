cask "nostreka" do
  version "0.1.0-alpha.18,0.1a18"
  sha256 "aafe99333f4820d2ef02b44b4ceb0ff84b85456e8680d648fba5a69f2199001e"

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
