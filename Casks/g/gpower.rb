cask "gpower" do
  version "3.1.9.7"
  sha256 "c3b9e7eb484eabd540b72975c24cccfecfe743f5e3e46e903acb615379d59bad"

  url "https://www.psychologie.hhu.de/fileadmin/redaktion/Fakultaeten/Mathematisch-Naturwissenschaftliche_Fakultaet/Psychologie/AAP/gpower/GPowerMac_#{version}.zip"
  name "G*Power"
  desc "Statistical power analysis tool"
  homepage "https://www.psychologie.hhu.de/arbeitsgruppen/allgemeine-psychologie-und-arbeitspsychologie/gpower"

  livecheck do
    url :homepage
    regex(/GPowerMac[._-]v?(\d+(?:\.\d+)+)\.zip/i)
  end

  depends_on :macos

  app "G*Power.app"
end
