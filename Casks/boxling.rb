cask "boxling" do
  version "0.1.4"
  sha256 "04dabc81d423811a2cec08e3993ece18904481abe9806ffe481503d7045101f0"

  url "https://github.com/janpmz/boxling/releases/download/v#{version}/Boxling-#{version}-arm64.pkg"
  name "Boxling"
  desc "Secure local sandboxes for macOS"
  homepage "https://github.com/janpmz/boxling"

  depends_on arch: :arm64
  depends_on macos: :tahoe

  pkg "Boxling-#{version}-arm64.pkg"
end
