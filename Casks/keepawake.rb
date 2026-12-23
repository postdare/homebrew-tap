cask "keepawake" do
  version "1.0.0"
  sha256 "41193ad90ab94fc4a984231385f605ab6a78e403d506031b1ef729ed67987739"

  url "https://github.com/postdare/KeepAwake/releases/download/v#{version}/KeepAwake-#{version}.zip"
  name "KeepAwake"
  desc "Lightweight macOS menu bar app to keep your Mac awake"
  homepage "https://github.com/postdare/KeepAwake"

  depends_on macos: ">= :sonoma"

  app "KeepAwake.app"
end
