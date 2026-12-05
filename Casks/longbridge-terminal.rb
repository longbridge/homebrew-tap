cask "longbridge-terminal" do
  version "0.34.0"

  on_arm do
    url "https://github.com/longbridge/longbridge-terminal/releases/download/v0.34.0/longbridge-terminal-darwin-arm64.tar.gz"
    sha256 "b1e410184a6e29a47c614e602a7783873e2281475b8c788a583f050190b99827"
  end

  on_intel do
    url "https://github.com/longbridge/longbridge-terminal/releases/download/v0.34.0/longbridge-terminal-darwin-amd64.tar.gz"
    sha256 "a02b75d36192884a9cebbda694c815b36419cfb6c6e6f9795438823216aa8341"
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
