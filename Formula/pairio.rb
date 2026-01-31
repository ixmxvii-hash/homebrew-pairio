class Pairio < Formula
  desc "AirPods Audio Sharing for Mac - Share audio with multiple AirPods"
  homepage "https://github.com/ixmxvii-hash/Pairio"
  url "https://github.com/ixmxvii-hash/Pairio.git", tag: "v1.0.0"
  license "MIT"
  head "https://github.com/ixmxvii-hash/Pairio.git", branch: "main"

  depends_on :macos
  depends_on :xcode => ["16.0", :build]

  def install
    # Build with sandbox disabled for SPM compatibility
    system "xcodebuild", "-workspace", "Pairio.xcworkspace",
                         "-scheme", "Pairio",
                         "-configuration", "Release",
                         "-derivedDataPath", "build",
                         "-destination", "platform=macOS",
                         "-skipPackagePluginValidation",
                         "-disableSandbox",
                         "CODE_SIGN_IDENTITY=-",
                         "CODE_SIGNING_ALLOWED=YES",
                         "build"

    prefix.install "build/Build/Products/Release/Pairio.app"
  end

  def caveats
    <<~EOS
      Pairio has been installed to:
        #{prefix}/Pairio.app

      To launch, run:
        open #{prefix}/Pairio.app

      Or copy to Applications:
        cp -R #{prefix}/Pairio.app /Applications/

      Pairio runs in the menu bar - look for the headphone icon.
    EOS
  end

  test do
    assert_predicate prefix/"Pairio.app", :exist?
  end
end
