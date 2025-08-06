require_relative "lib/assembling_machine/version"

Gem::Specification.new do |spec|
  spec.name        = "assembling_machine"
  spec.version     = AssemblingMachine::VERSION
  spec.authors     = [ "firewalker06" ]
  spec.email       = [ "didik.wicaksono@gmail.com" ]
  spec.homepage    = "TODO"
  spec.summary     = "TODO: Summary of AssemblingMachine."
  spec.description = "TODO: Description of AssemblingMachine."
  spec.license     = "MIT"

  # Prevent pushing this gem to RubyGems.org. To allow pushes either set the "allowed_push_host"
  # to allow pushing to a single host or delete this section to allow pushing to any host.
  spec.metadata["allowed_push_host"] = "TODO: Set to 'http://mygemserver.com'"

  spec.metadata["homepage_uri"] = spec.homepage
  spec.metadata["source_code_uri"] = "TODO: Put your gem's public repo URL here."
  spec.metadata["changelog_uri"] = "TODO: Put your gem's CHANGELOG.md URL here."

  spec.files = Dir.chdir(File.expand_path(__dir__)) do
    Dir["{app,config,db,lib}/**/*", "MIT-LICENSE", "Rakefile", "README.md"]
  end

  spec.add_dependency "rails", ">= 8.0.2"
end
