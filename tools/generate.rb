require "digest"
require "pathname"

anitrack = ARGV.first == "--anitrack"
ARGV.shift if anitrack
token = anitrack ? "anitrack" : "pureviewer"
version, directory, output = ARGV
abort "Usage: ruby tools/generate.rb [--anitrack] X.Y.Z ASSETS NEW_DIRECTORY" unless ARGV.length == 3 && /\A\d+\.\d+\.\d+\z/.match?(version)

assets = Pathname(directory)
prefix = "#{anitrack ? "AniTrack" : "PureViewer"}-#{version}"
arm = "#{prefix}-arm64.dmg"
intel = "#{prefix}-x86_64.dmg"
source = "#{prefix}-source.tar.gz"
# Each upstream workflow writes SHA256SUMS in its own order.
names = anitrack ? [arm, source, "#{prefix}-x86_64.AppImage", intel] : [arm, intel, source]
names += %w[LICENSE THIRD-PARTY-NOTICES.txt]
abort "Unexpected release files" unless assets.children.map { |file| file.basename.to_s }.sort == (names + ["SHA256SUMS"]).sort
assets.children.each do |file|
  abort "Invalid asset: #{file}" unless file.file? && !file.symlink? && file.size.positive?
end
digests = names.to_h { |name| [name, Digest::SHA256.file(assets/name).hexdigest] }
manifest = digests.map { |name, digest| "#{digest}  #{name}\n" }.join
abort "Invalid release checksums" unless (assets/"SHA256SUMS").read == manifest
values = { "VERSION" => version, "ARM" => digests.fetch(arm), "INTEL" => digests.fetch(intel), "SOURCE" => digests.fetch(source) }
root = Pathname(output)
root.mkdir
%w[Casks Formula].each do |kind|
  filename = anitrack ? "anitrack-#{kind}.rb.in" : "#{kind}.rb.in"
  template = (Pathname(__dir__)/filename).read
  (root/kind).mkdir
  (root/kind/"#{token}.rb").write(template.gsub(/@([A-Z]+)@/) { values.fetch(Regexp.last_match(1)) })
end
