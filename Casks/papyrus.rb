cask "papyrus" do
  version "0.0.1"
  sha256 "46c9be22f2b90834114a56b9e59441cd02486cdd153f955a7dfd768911ed137e"

  url "https://github.com/yassinmziya/homebrew-tap/releases/download/papyrus-v#{version}/papyrus.zip"
  name "Papyrus"
  desc "Markdown-native note app"
  homepage "https://github.com/yassinmziya/homebrew-tap"

  depends_on macos: :tahoe

  app "papyrus.app"
end
