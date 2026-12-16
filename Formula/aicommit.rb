class Aicommit < Formula
  desc "AI-generated git commit messages"
  homepage "https://github.com/suenot/aicommit"
  version "0.1.144"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/suenot/aicommit/releases/download/v0.1.144/aicommit-macos-aarch64"
      sha256 "2b5d3ca66add906dd81e11468babca6d57744a8588095c2b930c46699fbec3cc"
    end
    on_intel do
      url "https://github.com/suenot/aicommit/releases/download/v0.1.144/aicommit-macos-x86_64"
      sha256 "c72dede95f8b9fe1603fec4c3fa8281dc7111ed0d83d7b6dce687d64059249ec"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/suenot/aicommit/releases/download/v0.1.144/aicommit-linux-aarch64"
      sha256 "252a2fcd1c97415b0989d65387d1f9d1606b6e113f234c2e09adcf4c16362706"
    end
    on_intel do
      url "https://github.com/suenot/aicommit/releases/download/v0.1.144/aicommit-linux-x86_64"
      sha256 "67a6e7456bb80210b8bbc2587406f24152543c27831f837ea01cb1871b453053"
    end
  end

  def install
    bin.install Dir["aicommit-*"].first => "aicommit"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/aicommit --version")
  end
end
