# Interpret just the generated declarations in an isolated prefix. Never run Cargo or install an app.
require "pathname"
require "digest"

root = Pathname(ARGV.fetch(0))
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
    raise unless args == ["cargo", "install", "--locked"]
    (HOMEBREW_CELLAR/"pureviewer").mkpath
    (HOMEBREW_CELLAR/"pureviewer/pureviewer").write("synthetic")
  end

  def install_symlink(mapping)
    mapping.each { |source, target| (HOMEBREW_CELLAR/"pureviewer"/target).make_symlink(source) }
  end
end

class CaskFixture
  def initialize(cpu)
    @cpu = cpu
    @links = {}
  end

  def cask(token, &block)
    raise unless token == "pureviewer"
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
    raise "Uninstall the PureViewer formula" unless system(command, *args)
  end
  def binary(path, target: File.basename(path)) = @links[target] = path

  def url(value)
    cpu = @cpu == :arm ? "arm64" : "x86_64"
    file = "PureViewer-0.1.0-#{cpu}.dmg"
    raise unless value == "https://github.com/4ndrs/pureviewer/releases/download/v0.1.0/#{file}"
    raise unless @digest == Digest::SHA256.hexdigest("synthetic #{file}")
  end

  def install
    raise unless @platform == :macos
    @check.call
    raise unless @app == "PureViewer.app" && @links.keys.sort == %w[pureviewer pview]
    raise unless @links.values.uniq == [(appdir/"PureViewer.app/Contents/MacOS/pureviewer").to_s]
    (HOMEBREW_PREFIX/"Caskroom/pureviewer").mkpath
  end
end

def expect_conflict(type)
  yield
  raise "accepted conflicting #{type}"
rescue RuntimeError => e
  raise unless e.message.start_with?("Uninstall the PureViewer #{type}")
end

load (root/"Formula/pureviewer.rb").to_s
formula = Pureviewer.new
%i[arm intel].each do |cpu|
  cask = CaskFixture.new(cpu)
  cask.instance_eval((root/"Casks/pureviewer.rb").read)
  cask.install
  expect_conflict("cask") { formula.install }
  (HOMEBREW_PREFIX/"Caskroom/pureviewer").rmdir
  formula.install
  expect_conflict("formula") { cask.install }
  raise unless File.identical?(HOMEBREW_CELLAR/"pureviewer/pureviewer", HOMEBREW_CELLAR/"pureviewer/pview")
  (HOMEBREW_CELLAR/"pureviewer/pview").unlink
  (HOMEBREW_CELLAR/"pureviewer/pureviewer").unlink
  (HOMEBREW_CELLAR/"pureviewer").rmdir
end
