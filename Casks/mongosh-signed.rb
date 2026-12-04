cask "mongosh-signed" do
  version "2.14.3"
  sha256 "d1a226a2fa1eb6c68c7203aea933d2283b1430481fbd68e08967e51feb596ff5"

  url "https://github.com/mongodb-js/mongosh/releases/download/v#{version}/mongosh-#{version}-darwin-arm64.zip"
  name "MongoDB Shell (signed release build)"
  desc "MongoDB's official release build of mongosh, signed with MongoDB's Developer ID"
  homepage "https://www.mongodb.com/docs/mongodb-shell/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64

  binary "mongosh-#{version}-darwin-arm64/bin/mongosh"
  manpage "mongosh-#{version}-darwin-arm64/mongosh.1.gz"
end
