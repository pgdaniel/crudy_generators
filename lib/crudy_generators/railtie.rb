require 'rails'

# module CrudyGenerators
#   class Railtie < Rails::Railtie
#     generators do
#       require 'crudy_generators/generators/crud_views_generator'
#       require 'crudy_generators/generators/crud_controller_generator'
#     end
#   end
# end

module CrudyGenerators
  class Railtie < Rails::Railtie
    # Load generators when Rails boots
    initializer 'crudy_generators.load_generators' do
      require_relative 'generators/crud_views_generator'
      require_relative 'generators/crud_controller_generator'
    end
  end
end