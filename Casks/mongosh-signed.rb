cask "mongosh-signed" do
  version "2.14.4"
  sha256 "6da40b1799e4879eecfe32f430ec6e8076c1397860ccb6c7c636d0cf4da4b59e"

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
