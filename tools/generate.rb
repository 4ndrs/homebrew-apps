require "digest"
require "pathname"

version, directory, output = ARGV
abort "Usage: ruby tools/generate.rb X.Y.Z ASSETS NEW_DIRECTORY" unless ARGV.length == 3 && /\A\d+\.\d+\.\d+\z/.match?(version)

assets = Pathname(directory)
prefix = "PureViewer-#{version}"
names = ["#{prefix}-arm64.dmg", "#{prefix}-x86_64.dmg", "#{prefix}-source.tar.gz", "LICENSE", "THIRD-PARTY-NOTICES.txt"]
abort "Unexpected release files" unless assets.children.map { |file| file.basename.to_s }.sort == (names + ["SHA256SUMS"]).sort
assets.children.each do |file|
  abort "Invalid asset: #{file}" unless file.file? && !file.symlink? && file.size.positive?
end
digests = names.map { |name| Digest::SHA256.file(assets/name).hexdigest }
manifest = digests.zip(names).map { |digest, name| "#{digest}  #{name}\n" }.join
abort "Invalid release checksums" unless (assets/"SHA256SUMS").read == manifest
values = { "VERSION" => version, "ARM" => digests[0], "INTEL" => digests[1], "SOURCE" => digests[2] }
root = Pathname(output)
root.mkdir
%w[Casks Formula].each do |kind|
  template = (Pathname(__dir__)/"#{kind}.rb.in").read
  (root/kind).mkdir
  (root/kind/"pureviewer.rb").write(template.gsub(/@([A-Z]+)@/) { values.fetch(Regexp.last_match(1)) })
end
