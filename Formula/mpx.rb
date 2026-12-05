# Bumped automatically by mpx-cli's release workflow, which runs
# script/bump.py against the release's SHA256SUMS. Edit the shape here by
# hand; never hand-edit the URLs or the digests, or the next release will
# quietly overwrite them. The version lives only in the URLs — brew scans it
# from them, and `brew audit` rejects a `version` directive it can scan.
class Mpx < Formula
  desc "Companion CLI for Multiplex — bind a machine to the app from its own terminal"
  homepage "https://multiplexterm.dev"
  license "MIT"

  # Prebuilt binaries rather than a source build: `mpx bind` is usually run on
  # a server the user does not want to install a Rust toolchain on.
  on_macos do
    on_arm do
      url "https://github.com/multiplex-term/mpx-cli/releases/download/v0.2.0/mpx-v0.2.0-aarch64-apple-darwin.tar.gz"
      sha256 "ea581ad624e581844c4f8b4feca8490af3ac169d32f0fe67a825eb6aa3de8685"
    end
    on_intel do
      url "https://github.com/multiplex-term/mpx-cli/releases/download/v0.2.0/mpx-v0.2.0-x86_64-apple-darwin.tar.gz"
      sha256 "cc3a9b4eab709947c0de72eef62a5432f5694a6dd0b2b0f0ec5678e731c23e89"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/multiplex-term/mpx-cli/releases/download/v0.2.0/mpx-v0.2.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "96d1ea09a4bfd529dcd4672d3e8d4d378dfc6a06fad0ac45288b11025c8fc264"
    end
    on_intel do
      url "https://github.com/multiplex-term/mpx-cli/releases/download/v0.2.0/mpx-v0.2.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "d70224591b856339039d3e28128cc38849794c0bf114f355719519ba88f7b9e5"
    end
  end

  def install
    bin.install "mpx"
    # `multiplex` is the spelled-out alias every install channel carries. The
    # archive ships it as a real copy; link it here so `brew unlink` and
    # upgrades treat the pair as one thing.
    bin.install_symlink bin/"mpx" => "multiplex"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/mpx --version")
    # `bind --help` rather than plain `--help`: it is the subcommand the whole
    # tool exists for, and a broken argument tree usually shows up there first.
    assert_match "bind", shell_output("#{bin}/mpx bind --help")
    assert_match version.to_s, shell_output("#{bin}/multiplex --version")
  end
end
