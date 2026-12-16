class Aicommit < Formula
  desc "AI-generated git commit messages"
  homepage "https://github.com/suenot/aicommit"
  version "0.3.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/suenot/aicommit/releases/download/v0.3.0/aicommit-macos-aarch64"
      sha256 "6bf1968dbe68c120be0ba0f488975da63d38443e9c0a74cdf0cea0667b25d755"
    end
    on_intel do
      url "https://github.com/suenot/aicommit/releases/download/v0.3.0/aicommit-macos-x86_64"
      sha256 "676336ed72582f7d78fb6f6491d9f840501b776f6f4b5b050cd6d74418f2521d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/suenot/aicommit/releases/download/v0.3.0/aicommit-linux-aarch64"
      sha256 "e49ee7d8e0afc29c81e22b507436f88fc9ba8fe339c644092ab632eeaea7918d"
    end
    on_intel do
      url "https://github.com/suenot/aicommit/releases/download/v0.3.0/aicommit-linux-x86_64"
      sha256 "232aaf1e0d215bc23ae6c6a9fb10ae85db97137c542e2f8178ddcd916e726361"
    end
  end

  def install
    bin.install Dir["aicommit-*"].first => "aicommit"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/aicommit --version")
  end
end
