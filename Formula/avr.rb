class Avr < Formula
  desc "Avrea command-line client"
  homepage "https://avrea.com/"
  # `brew tap` loads the formula for every OS and architecture, so each needs
  # a URL. Intel Macs get this one but are refused by `depends_on arch`.
  url "https://github.com/avrea-com/cli/releases/download/v0.14.0/avr_0.14.0_darwin_arm64.tar.gz"
  version "0.14.0"
  sha256 "75e2ff0fd03589d64f5b43a470b98afca68ae038e8da4d779c0181bdc30b6b7e"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
    depends_on macos: :ventura
  end

  on_linux do
    on_intel do
      url "https://github.com/avrea-com/cli/releases/download/v0.14.0/avr_0.14.0_linux_amd64.tar.gz"
      sha256 "860c346c9ee3183894e380d8d8c9fc9b502d3ba6fb04b35c79b26d9aa0c65a3d"
    end
    on_arm do
      url "https://github.com/avrea-com/cli/releases/download/v0.14.0/avr_0.14.0_linux_arm64.tar.gz"
      sha256 "2eb442296f516b547bfa6031b5ed2763517f5aac1c818a4c08e7947effdef375"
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
