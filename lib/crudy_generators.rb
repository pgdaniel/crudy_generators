require_relative "crudy_generators/version"
require 'crudy_generators/railtie' if defined?(Rails)

module CrudyGenerators
  class Error < StandardError; end
end