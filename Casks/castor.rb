cask "castor" do
  arch arm: "arm64", intel: "amd64"

  version "v2.6.1"
  sha256 arm:   "95aa49ebd9144dc8d1522beb55b07c4a055cd2d478dae7d313186d9b6d7eca32",
         intel: "a13e62ddbbbfeb4338d2a8e668b4375ff0ca59c499899ba1b777e6d398eac3b5"

  url "https://github.com/stupside/castor/releases/download/#{version}/castor_#{version}_darwin_#{arch}.tar.gz"
  name "castor"
  desc "Cast video streams to networked devices"
  homepage "https://github.com/stupside/castor"

  binary "castor"

  # Unsigned, so Gatekeeper would quarantine it. The block form of postflight is
  # deprecated, and postflight_steps has neither system_command nor staged_path.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-cr", "{{staged_path}}/castor"]
  end
end
