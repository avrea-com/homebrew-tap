class Avr < Formula
  desc "Avrea command-line client"
  homepage "https://avrea.com/"
  # `brew tap` loads the formula for every OS and architecture, so each needs
  # a URL. Intel Macs get this one but are refused by `depends_on arch`.
  url "https://github.com/avrea-com/cli/releases/download/v0.14.1/avr_0.14.1_darwin_arm64.tar.gz"
  version "0.14.1"
  sha256 "a5ff42ca21b953b9ab3681e5eadadf67c3a68672aec6b23147d74d6c0831e086"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
    depends_on macos: :ventura
  end

  on_linux do
    on_intel do
      url "https://github.com/avrea-com/cli/releases/download/v0.14.1/avr_0.14.1_linux_amd64.tar.gz"
      sha256 "e062c3bec7722ae4c0997f2904e253748e59a38a301f2f93ab1f8808b72512c2"
    end
    on_arm do
      url "https://github.com/avrea-com/cli/releases/download/v0.14.1/avr_0.14.1_linux_arm64.tar.gz"
      sha256 "86c6be3753b31d116ca4b0dc407addd09d05cf0041d4a3f4c80d05270d5e700b"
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
