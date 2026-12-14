cask "boxling" do
  version "0.1.5"
  sha256 "e4ba8c0706dd23ac02f668031f5f8910cd22d9fa59601a012734a08ec0458548"

  url "https://github.com/janpmz/boxling/releases/download/v#{version}/Boxling-#{version}-arm64.pkg"
  name "Boxling"
  desc "Secure local sandboxes for macOS"
  homepage "https://github.com/janpmz/boxling"

  depends_on arch: :arm64
  depends_on macos: :tahoe

  pkg "Boxling-#{version}-arm64.pkg"

  # Homebrew runs installer scripts before the pkg. Query the existing Boxling
  # service as the current user, while it can still report which boxes are up.
  installer script: {
    executable: RbConfig.ruby,
    args:       [Tap.fetch("janpmz/tap").path/"libexec/check-boxling-install.rb"],
  }
end
