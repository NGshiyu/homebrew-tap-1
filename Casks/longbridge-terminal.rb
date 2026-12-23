cask "longbridge-terminal" do
  version "0.35.1"

  on_arm do
    url "https://github.com/longbridge/longbridge-terminal/releases/download/v0.35.1/longbridge-terminal-darwin-arm64.tar.gz"
    sha256 "617abc2d05e618691631a631c2049eb4c354209abc22daa68d57cee770ba1c60"
  end

  on_intel do
    url "https://github.com/longbridge/longbridge-terminal/releases/download/v0.35.1/longbridge-terminal-darwin-amd64.tar.gz"
    sha256 "7dbe2360129a7791db9cc8e4f7ccff7c1b1c6e2bf108e011d275133b532ceea0"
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
