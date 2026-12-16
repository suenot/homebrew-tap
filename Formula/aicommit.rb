class Aicommit < Formula
  desc "AI-generated git commit messages"
  homepage "https://github.com/suenot/aicommit"
  version "0.2.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/suenot/aicommit/releases/download/v0.2.0/aicommit-macos-aarch64"
      sha256 "ed7a0e5589dbe9e444e78aa392e3e619fc44ba38f121881d9152f9817060647a"
    end
    on_intel do
      url "https://github.com/suenot/aicommit/releases/download/v0.2.0/aicommit-macos-x86_64"
      sha256 "1fcdc47e23cb4d1bb28cf8fc1532fb27afc1a75d1977b490c006a2967ca4a1c7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/suenot/aicommit/releases/download/v0.2.0/aicommit-linux-aarch64"
      sha256 "3de0f5f68be83d2589c8af23c7a55204b4b6de30bb0dd338c2d6728444bec724"
    end
    on_intel do
      url "https://github.com/suenot/aicommit/releases/download/v0.2.0/aicommit-linux-x86_64"
      sha256 "676f5183b69feea874a5af7068830b9431b7e8a5dada035501ca252d481be056"
    end
  end

  def install
    bin.install Dir["aicommit-*"].first => "aicommit"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/aicommit --version")
  end
end
