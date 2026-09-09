cask "codeup" do
  arch arm: "arm64", intel: "amd64"

  version "0.2.1"
  sha256 arm:   "edea603e3a4ecf9b0a13c2c97c4570af2ae4a744a16b8034dc035cdae5c75cfb",
         intel: "19e64089c51f3396a6387db13379871e50d986214a29a72987f4ab66fb2fd245"

  url "https://github.com/postdare/codeup-cli/releases/download/v#{version}/codeup-#{version}-darwin-#{arch}.tar.gz"
  name "codeup"
  desc "CLI for Aliyun Yunxiao Codeup (create merge requests, etc.)"
  homepage "https://github.com/postdare/codeup-cli"

  binary "codeup"

  postflight do
    if system_command("/usr/bin/xattr", args: ["-h"]).exit_status == 0
      system_command "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "#{staged_path}/codeup"]
    end
  end
end
