require_relative "lib/crudy_generators/version"

# crudy_generators.gemspec
Gem::Specification.new do |spec|
  spec.name          = "crudy_generators"
  spec.version       = "0.0.1"
  spec.authors       = ["Paul Daniel"]
  spec.email         = ["paulgdan@gmail.com"]
  spec.summary       = "Generate CRUD controllers and views for Rails 8 applications"
  spec.description   = "A Rails gem that provides generators for creating index/show views and full CRUD controllers with support for namespaced paths and modern Rails 8 conventions."
  spec.homepage      = "https://github.com/pgdaniel/crudy_generators"
  spec.license       = "MIT"
  spec.required_ruby_version = ">= 3.0.0"

  spec.files         = Dir["lib/**/*", "README.md", "LICENSE.txt"]
  spec.require_paths = ["lib"]

  spec.add_dependency "rails", ">= 8.0"
  spec.add_development_dependency "bundler", "~> 2.0"
end

