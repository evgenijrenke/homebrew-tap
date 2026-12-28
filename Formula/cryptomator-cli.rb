class CryptomatorCli < Formula
  desc "Command-line interface for Cryptomator vaults"
  homepage "https://github.com/cryptomator/cli"
  license "AGPL-3.0-only"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/cryptomator/cli/releases/download/0.7.1/cryptomator-cli-0.7.1-mac-arm64.zip"
      sha256 "bc70b0826f66059419ab60b79e7e3629459fae1fa39df0f8c0cf0f555a732a1e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/cryptomator/cli/releases/download/0.7.1/cryptomator-cli-0.7.1-linux-aarch64.zip"
      sha256 "f55ec8b88b8d3dd3fe7487048059a7b57de0416dcf96de47e68a0ab67119192c"
    end

    on_intel do
      url "https://github.com/cryptomator/cli/releases/download/0.7.1/cryptomator-cli-0.7.1-linux-x64.zip"
      sha256 "770338fea215c48a0e914a5d838054a55f74139867cef9e256e0f3800855480d"
    end
  end

  def install
    if OS.mac?
      app_contents = Pathname("Contents")
      odie "Cryptomator CLI app contents were not found in the release archive" unless app_contents.directory?

      (libexec/"cryptomator-cli.app").install app_contents
      bin.write_exec_script libexec/"cryptomator-cli.app/Contents/MacOS/cryptomator-cli"
    else
      executable = Pathname("bin/cryptomator-cli")
      odie "Cryptomator CLI executable was not found in the release archive" unless executable.executable?

      libexec.install Dir["*"]
      bin.write_exec_script libexec/"bin/cryptomator-cli"
    end
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cryptomator-cli --version")
  end
end
