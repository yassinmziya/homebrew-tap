cask "papyrus" do
  # Replace both placeholders after publishing the first release.
  version "0.0.0"
  sha256 "0000000000000000000000000000000000000000000000000000000000000000"

  url "https://github.com/yassinmziya/homebrew-tap/releases/download/papyrus-v#{version}/papyrus-#{version}.zip"
  name "Papyrus"
  desc "Markdown-native note app"
  homepage "https://github.com/yassinmziya/homebrew-tap"

  depends_on macos: :tahoe

  app "papyrus.app"
end
