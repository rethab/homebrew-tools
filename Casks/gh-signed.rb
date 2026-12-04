cask "gh-signed" do
  version "2.106.1"
  sha256 "629e8b6ea3d0e915091e65ef6477515c839885eba7c188383dc8773702c746d1"

  url "https://github.com/cli/cli/releases/download/v#{version}/gh_#{version}_macOS_arm64.zip"
  name "GitHub CLI (signed release build)"
  desc "GitHub's official release build of gh, signed with GitHub's Developer ID"
  homepage "https://cli.github.com/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64

  binary "gh_#{version}_macOS_arm64/bin/gh"
  manpage "gh_#{version}_macOS_arm64/share/man/man1/gh.1"
  generate_completions_from_executable "gh_#{version}_macOS_arm64/bin/gh", "completion",
                                       shell_parameter_format: :arg
end
