cask "boxling" do
  version "0.1.3"
  sha256 "bcd047ef0767b6fce2fe5fc493ae80e5065f7e6e71740bca275abaa1f96f1c14"

  url "https://github.com/janpmz/boxling/releases/download/v#{version}/Boxling-#{version}-arm64.pkg"
  name "Boxling"
  desc "Secure local sandboxes for macOS"
  homepage "https://github.com/janpmz/boxling"

  depends_on arch: :arm64
  depends_on macos: :tahoe

  pkg "Boxling-#{version}-arm64.pkg"
end
