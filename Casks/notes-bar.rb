cask "notes-bar" do
  version "1.2.0"
  sha256 "060f0eb32ca7cf20be8a241c2b2571585d0e304ea4d2af256c5d15119135d5db"

  url "https://github.com/arthurhsmelo/notes-bar/releases/download/v#{version}/NotesBar-#{version}.zip"
  name "Notes Bar"
  desc "Minimal menu bar notes with a daily review"
  homepage "https://github.com/arthurhsmelo/notes-bar"

  depends_on macos: :sonoma

  app "Notes Bar.app"

  uninstall quit: "io.github.arthurhsmelo.notes-bar"

  zap trash: "~/Library/Application Support/MenuBarNotes"

  caveats <<~EOS
    Notes Bar is not signed with an Apple Developer ID. The first time you open it,
    go to System Settings › Privacy & Security and click "Open Anyway".
  EOS
end
