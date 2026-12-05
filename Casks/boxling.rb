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

  # Homebrew runs installer scripts before the pkg. Query the existing Boxling
  # service as the current user, while it can still report which boxes are up.
  installer script: {
    executable: RbConfig.ruby,
    args:       [Tap.fetch("janpmz/tap").path/"libexec/check-boxling-install.rb"],
  }
end
