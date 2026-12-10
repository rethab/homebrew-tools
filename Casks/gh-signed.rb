cask "gh-signed" do
  version "2.107.0"
  sha256 "91e143fc21df77ec3130b7e68711f71075dd6aae330296f25fc8819a2f574fbe"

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
