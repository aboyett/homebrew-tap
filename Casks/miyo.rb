cask "miyo" do
  version "0.4.5"
  sha256 arm:          "72e1caf72d87cabbb52a995616de829eae533a933240dc3c02b2b92f7d721462",
         x86_64_linux: "d76c6f255625b0b0884fddf46d42d88aa668ad339962e5cc994baf2e947f758e"

  on_macos do
    url "https://github.com/Brevilabs/miyo-releases/releases/download/v#{version}/Miyo-#{version}-arm64.dmg"

    depends_on arch: :arm64
    depends_on macos: :monterey

    app "Miyo.app"
  end
  on_linux do
    url "https://github.com/Brevilabs/miyo-releases/releases/download/v#{version}/Miyo-#{version}-x86_64.AppImage"

    depends_on arch: :x86_64

    app_image "Miyo-#{version}-x86_64.AppImage", target: "Miyo.AppImage"
  end

  name "Miyo"
  desc "Local context hub that connects AI apps to your folders"
  homepage "https://www.miyo.md/"

  livecheck do
    url :url
    strategy :github_latest
  end

  zap trash: [
    "~/.config/Miyo",
    "~/.miyo",
    "~/Library/Application Support/Miyo",
  ]
end
