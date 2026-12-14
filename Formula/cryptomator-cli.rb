class CryptomatorCli < Formula
  desc "Command-line interface for Cryptomator vaults"
  homepage "https://github.com/cryptomator/cli"
  license "AGPL-3.0-only"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/cryptomator/cli/releases/download/0.7.0/cryptomator-cli-0.7.0-mac-arm64.zip"
      sha256 "f8d2ed3394ebfa8497b8c761339e43d688537661bed36fc41eb6f80a81a4dbd8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/cryptomator/cli/releases/download/0.7.0/cryptomator-cli-0.7.0-linux-aarch64.zip"
      sha256 "760ccdb3866658ef92266709e45f062fc55764f7c5a8994b955a384b3bdf7b57"
    end

    on_intel do
      url "https://github.com/cryptomator/cli/releases/download/0.7.0/cryptomator-cli-0.7.0-linux-x64.zip"
      sha256 "843f9cfa0a147161464cb35e2e420849ea144a57e64e96fea35d7475389e3d5d"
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
