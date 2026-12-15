cask "polarclock" do
  version "1.1.1"
  sha256 "d0b6491efcc3d76af04fdf4aeb6d2bf7c8ec7a32dc1a2950d3f300cb9d70dd87"

  url "https://github.com/ryanrishi/PolarClock/releases/download/v#{version}/PolarClock.saver.zip"
  name "PolarClock"
  desc "Screen saver that draws the date and time as concentric arcs"
  homepage "https://github.com/ryanrishi/PolarClock"

  depends_on :macos

  screen_saver "PolarClock.saver"

  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-cr", "#{Dir.home}/Library/Screen Savers/PolarClock.saver"]
  end
end
