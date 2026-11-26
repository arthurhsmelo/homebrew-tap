cask "notes-bar" do
  version "1.0.0"
  sha256 "9f6bc2b3b1ec597e0a5fdcdf41ae104c3489776fbf30945a78841c805d5e8f52"

  url "https://github.com/arthurhsmelo/notes-bar/releases/download/v#{version}/NotesBar-#{version}.zip"
  name "Notes Bar"
  desc "Minimal menu bar notes with a daily review"
  homepage "https://github.com/arthurhsmelo/notes-bar"

  depends_on arch: :arm64
  depends_on macos: ">= :sonoma"

  app "Notes Bar.app"

  uninstall quit: "io.github.arthurhsmelo.notes-bar"

  zap trash: "~/Library/Application Support/MenuBarNotes"

  caveats <<~EOS
    Notes Bar is not signed with an Apple Developer ID. The first time you open it,
    go to System Settings › Privacy & Security and click "Open Anyway".
  EOS
end
