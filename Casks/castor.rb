cask "castor" do
  arch arm: "arm64", intel: "amd64"

  version "v2.6.0"
  sha256 arm:   "887b7fc5c3f056b5bd5535a4e101a2b905d38398b3ec216f45483c122798bf06",
         intel: "a224fd766bbb30791feafa8c19e680fbf49855c6edf9a0d2c58518932761cc60"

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
