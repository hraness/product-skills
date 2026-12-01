# The tap's generated OH cask layout (hraness/homebrew-tap 284e0406) with placeholder
# release values and origins.
cask "oh" do
  version "__VERSION__,__BUILD__"
  sha256 "__SHA__"

  url "__ORIGIN__/downloads/__SHA__/OH-#{version.csv.first}.zip"
  name "OH"
  desc "Supervise Claude Code and Codex sessions across models and machines"
  homepage "__SITE__/"

  livecheck do
    url "__SITE__/appcast.xml"
    strategy :xml do |xml|
      xml.get_elements("rss/channel/item").each_with_object([]) do |item, versions|
        short_version = item.elements["sparkle:shortVersionString"]&.text&.strip
        build = item.elements["sparkle:version"]&.text&.strip
        next unless short_version&.match?(/\A\d+\.\d+\.\d+\z/)
        next unless build&.match?(/\A[1-9]\d*\z/)

        versions << "#{short_version},#{build}"
      end
    end
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "Oh.app"
end
