cask "notes-bar" do
  version "1.1.0"
  sha256 "89a8980c10194fba1a1430b3832e1c16c2ec7081a0d46c751b66c577d1b01160"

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
