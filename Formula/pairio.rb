class Pairio < Formula
  desc "AirPods Audio Sharing for Mac - Share audio with multiple AirPods"
  homepage "https://github.com/ixmxvii-hash/Pairio"
  url "https://github.com/ixmxvii-hash/Pairio.git", tag: "v1.0.0"
  license "MIT"
  head "https://github.com/ixmxvii-hash/Pairio.git", branch: "main"

  depends_on :macos
  depends_on :xcode => ["16.0", :build]

  def install
    system "xcodebuild", "-workspace", "Pairio.xcworkspace",
                         "-scheme", "Pairio",
                         "-configuration", "Release",
                         "-derivedDataPath", "build",
                         "-destination", "platform=macOS",
                         "CODE_SIGN_IDENTITY=-",
                         "CODE_SIGNING_ALLOWED=YES",
                         "build"

    prefix.install "build/Build/Products/Release/Pairio.app"
  end

  def post_install
    # Create symlink in /Applications for easier access
    app_path = prefix/"Pairio.app"
    target = Pathname.new("/Applications/Pairio.app")

    if app_path.exist? && !target.exist?
      ohai "Creating symlink in /Applications..."
      system "ln", "-sf", app_path, "/Applications/Pairio.app"
    end
  end

  def caveats
    <<~EOS
      Pairio has been installed to:
        #{prefix}/Pairio.app

      To launch, use Spotlight (⌘+Space) and search for "Pairio",
      or run:
        open #{prefix}/Pairio.app

      Pairio runs in the menu bar - look for the headphone icon.
    EOS
  end

  test do
    assert_predicate prefix/"Pairio.app", :exist?
  end
end
