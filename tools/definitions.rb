# Interpret just the generated declarations in an isolated prefix. Never run Cargo or install an app.
require "pathname"
require "digest"

root = Pathname(ARGV.fetch(0))
TOKEN = ARGV.fetch(1)
VERSION = ARGV.fetch(2)
APP = { "pureviewer" => "PureViewer", "anitrack" => "AniTrack" }.fetch(TOKEN)
HOMEBREW_PREFIX = root/"test-prefix"
HOMEBREW_CELLAR = HOMEBREW_PREFIX/"Cellar"
HOMEBREW_PREFIX.mkdir

class Formula
  def self.desc(*) = nil
  def self.homepage(*) = nil
  def self.url(*) = nil
  def self.sha256(*) = nil
  def self.license(*) = nil
  def self.depends_on(*) = nil
  def self.test = nil

  def odie(message) = raise(message)
  def std_cargo_args = ["--locked"]
  def bin = self

  def system(*args)
    expected = ["cargo", "install", "--locked"]
    expected << "--offline" if TOKEN == "anitrack"
    raise unless args == expected
    (HOMEBREW_CELLAR/TOKEN).mkpath
    (HOMEBREW_CELLAR/"#{TOKEN}/#{TOKEN}").write("synthetic")
  end

  def install_symlink(mapping)
    mapping.each { |source, target| (HOMEBREW_CELLAR/TOKEN/target).make_symlink(source) }
  end
end

class CaskFixture
  def initialize(cpu)
    @cpu = cpu
    @links = {}
  end

  def cask(token, &block)
    raise unless token == TOKEN
    instance_eval(&block)
  end

  def arch(**values) = @arch ||= values.fetch(@cpu)
  def version(value = nil) = @version ||= value
  def sha256(**values) = @digest = values.fetch(@cpu)
  def name(*) = nil
  def homepage(*) = nil
  def desc(*) = nil
  def depends_on(value) = @platform = value
  def appdir = HOMEBREW_PREFIX/"Applications"
  def app(value) = @app = value
  def preflight_steps(&block) = @check = block

  def run(command, args:)
    raise unless command == "/bin/test"
    args = args.map { |arg| arg.gsub("{{HOMEBREW_CELLAR}}", HOMEBREW_CELLAR.to_s) }
    raise "Uninstall the #{APP} formula" unless system(command, *args)
  end
  def binary(path, target: File.basename(path)) = @links[target] = path

  def url(value)
    cpu = @cpu == :arm ? "arm64" : "x86_64"
    file = "#{APP}-#{VERSION}-#{cpu}.dmg"
    raise unless value == "https://github.com/4ndrs/#{TOKEN}/releases/download/v#{VERSION}/#{file}"
    raise unless @digest == Digest::SHA256.hexdigest("synthetic #{file}")
  end

  def install
    raise unless @platform == :macos
    @check.call
    commands = TOKEN == "pureviewer" ? %w[pureviewer pview] : %w[anitrack]
    raise unless @app == "#{APP}.app" && @links.keys.sort == commands
    raise unless @links.values.uniq == [(appdir/"#{APP}.app/Contents/MacOS/#{TOKEN}").to_s]
    (HOMEBREW_PREFIX/"Caskroom/#{TOKEN}").mkpath
  end
end

def expect_conflict(type)
  yield
  raise "accepted conflicting #{type}"
rescue RuntimeError => e
  raise unless e.message.start_with?("Uninstall the #{APP} #{type}")
end

load (root/"Formula/#{TOKEN}.rb").to_s
formula = Object.const_get(TOKEN.capitalize).new
%i[arm intel].each do |cpu|
  cask = CaskFixture.new(cpu)
  cask.instance_eval((root/"Casks/#{TOKEN}.rb").read)
  cask.install
  expect_conflict("cask") { formula.install }
  (HOMEBREW_PREFIX/"Caskroom/#{TOKEN}").rmdir
  formula.install
  expect_conflict("formula") { cask.install }
  if TOKEN == "pureviewer"
    raise unless File.identical?(HOMEBREW_CELLAR/"#{TOKEN}/#{TOKEN}", HOMEBREW_CELLAR/"pureviewer/pview")
    (HOMEBREW_CELLAR/"pureviewer/pview").unlink
  end
  (HOMEBREW_CELLAR/"#{TOKEN}/#{TOKEN}").unlink
  (HOMEBREW_CELLAR/TOKEN).rmdir
end
