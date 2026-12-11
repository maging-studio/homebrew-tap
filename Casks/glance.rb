cask "glance" do
  version "0.3.1"
  sha256 "8c334e6eb0b442f56f63b2651f190d78789c13af49e72986744005965a9e6559"

  url "https://github.com/maging-studio/glance/releases/download/v#{version}/Glance-#{version}.dmg",
      verified: "github.com/maging-studio/glance/"
  name "Glance"
  desc "Native Markdown viewer and Quick Look extension"
  homepage "https://glance.md/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Glance.app"

  zap trash: [
    "~/Library/Application Support/Glance",
    "~/Library/Caches/me.klim.Glance",
    "~/Library/Containers/me.klim.Glance.QuickLook",
    "~/Library/HTTPStorages/me.klim.Glance",
    "~/Library/Preferences/me.klim.Glance.plist",
    "~/Library/Saved Application State/me.klim.Glance.savedState",
  ]
end
