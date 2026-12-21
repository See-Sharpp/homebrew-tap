class Ghost < Formula
  desc "Peer-to-peer terminal chat over Yggdrasil"
  homepage "https://github.com/See-Sharpp/Ghost"
  version "1.0.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/See-Sharpp/Ghost/releases/download/v1.0.0/ghost-tui-v1.0.0-aarch64-apple-darwin.tar.gz"
      sha256 "1e429668494e125f04593daaf3f4b0f1a8b4d6a2550fde2c9affaa18057d6cd4"
    end

    on_intel do
      url "https://github.com/See-Sharpp/Ghost/releases/download/v1.0.0/ghost-tui-v1.0.0-x86_64-apple-darwin.tar.gz"
      sha256 "3533a01ce2611526247dd67c35aa588b635c108681874d3b0c16276b1398f4b0"
    end
  end

  on_linux do
    depends_on arch: :x86_64

    on_intel do
      url "https://github.com/See-Sharpp/Ghost/releases/download/v1.0.0/ghost-tui-v1.0.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "9cf329e8c8b67de33c76608bf3eafaa534342a3136fb4eab8db72b4b74728f59"
    end
  end

  def install
    libexec.install "ghost"

    (bin/"ghost").write <<~SH
      #!/bin/sh
      exec /usr/bin/sudo "#{libexec}/ghost" "$@"
    SH

    chmod 0755, bin/"ghost"
  end

  test do
    assert_predicate bin/"ghost", :executable?
  end
end
