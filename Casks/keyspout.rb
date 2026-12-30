cask "keyspout" do
  version "2.0.0-beta.2"
  sha256 "dce66260f41effb03ae2e58b8a205367150d49a71aec99aadc866da27b31f574"

  url "https://github.com/bruj0/keyspout/releases/download/v#{version}/Keyspout-#{version}-universal.dmg"
  name "Keyspout"
  desc "Local vault with Operator and Vault apps and the ksp command"
  homepage "https://bruj0.net/keyspout/"

  depends_on macos: :sonoma

  pkg "Keyspout.pkg"

  uninstall script:  {
              executable: "/Library/KeyspoutSetup/remove.sh",
              sudo:       true,
            },
            pkgutil: "org.keyspout.desktop.setup"

  caveats <<~EOS
    This beta uses ad hoc signatures. Apple has not notarized it.
    Finish setup in Terminal on the Operator desktop:
      /Library/KeyspoutSetup/Setup.command
    Quit both apps before uninstalling. Your CLI, account and vault stay on disk.
    https://bruj0.net/keyspout/docs/#desktop-setup
  EOS
end
