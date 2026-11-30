cask "longbridge-terminal" do
  version "0.33.0"

  on_arm do
    url "https://github.com/longbridge/longbridge-terminal/releases/download/v0.33.0/longbridge-terminal-darwin-arm64.tar.gz"
    sha256 "b5a14c1c3c25cb743eebb15987732044e89ecfdf4a47aa7b0f93d555313b9c75"
  end

  on_intel do
    url "https://github.com/longbridge/longbridge-terminal/releases/download/v0.33.0/longbridge-terminal-darwin-amd64.tar.gz"
    sha256 "2287ac0d56de02765845c6a07697c050d81002cab4dc0a66a0521b9151eb8f6c"
  end

  desc "Longbridge Terminal CLI for US and HK stock market data and trading"
  homepage "https://github.com/longbridge/longbridge-terminal"

  binary "longbridge"

  postflight do
    system_command "/usr/bin/xattr",
      args: ["-dr", "com.apple.quarantine", staged_path]
  end

  caveats <<~EOS
    Get started by running:
      longbridge -h
  EOS
end
