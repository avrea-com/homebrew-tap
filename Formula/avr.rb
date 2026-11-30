class Avr < Formula
  desc "Avrea command-line client"
  homepage "https://avrea.com/"
  # `brew tap` loads the formula for every OS and architecture, so each needs
  # a URL. Intel Macs get this one but are refused by `depends_on arch`.
  url "https://github.com/avrea-com/cli/releases/download/v0.13.0/avr_0.13.0_darwin_arm64.tar.gz"
  version "0.13.0"
  sha256 "20222b5948c8b4b60b0ecd68ff3bf07d9731210584ea4d081dbe1b23a7dd72d9"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
    depends_on macos: :ventura
  end

  on_linux do
    on_intel do
      url "https://github.com/avrea-com/cli/releases/download/v0.13.0/avr_0.13.0_linux_amd64.tar.gz"
      sha256 "83fad2120a28a3bfe4595e1c95df1aa4f939f13027a611ce61e412049816417f"
    end
    on_arm do
      url "https://github.com/avrea-com/cli/releases/download/v0.13.0/avr_0.13.0_linux_arm64.tar.gz"
      sha256 "7f3613db8d7b61ab249a456c0f5e506241738bbe794e2427553d95b1b52b3e03"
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
