class Avr < Formula
  desc "Avrea command-line client"
  homepage "https://avrea.com/"
  version "0.15.0"
  license "Apache-2.0"

  on_macos do
    depends_on macos: :ventura

    on_intel do
      url "https://github.com/avrea-com/cli/releases/download/v0.15.0/avr_0.15.0_darwin_amd64.tar.gz"
      sha256 "cd0fafc5104dae898850ea010d8b6fd760b3be53a7d51811c1aee1c704fdbf4a"
    end
    on_arm do
      url "https://github.com/avrea-com/cli/releases/download/v0.15.0/avr_0.15.0_darwin_arm64.tar.gz"
      sha256 "50a9178e4c3fd39f8fd629b6b82dbb2c77bdc7ddd3ce4b0f1390ef982bf59078"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/avrea-com/cli/releases/download/v0.15.0/avr_0.15.0_linux_amd64.tar.gz"
      sha256 "dc51236b6685118b4e7cf674b0d71f7b4167755c57c5e09007760c5d26052862"
    end
    on_arm do
      url "https://github.com/avrea-com/cli/releases/download/v0.15.0/avr_0.15.0_linux_arm64.tar.gz"
      sha256 "781743615912a58a1000833a40eace2778918c6f0e955c5effd2039b6dc32541"
    end
  end

  def install
    bin.install "avr"
    bash_completion.install "completions/avr.bash" => "avr"
    zsh_completion.install "completions/_avr"
    fish_completion.install "completions/avr.fish"
    man1.install Dir["man/man1/*.1"]
    doc.install "README.md", "THIRD-PARTY-NOTICES.txt"
  end

  test do
    assert_match "avr version #{version}", shell_output("#{bin}/avr --version")
    assert_match "USAGE", shell_output("#{bin}/avr repo --help")
  end
end
