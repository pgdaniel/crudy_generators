require 'rails/generators'
require 'rails/generators/named_base'

module CrudGenerators
  module Generators
    class CrudControllerGenerator < Rails::Generators::NamedBase
      source_root File.expand_path('templates', __dir__)
      
      class_option :path, type: :string, desc: "Namespace path for controller (e.g., admin, api/v1)"
      class_option :force, type: :boolean, default: false, desc: "Overwrite existing files"

      def generate_controller
        @model_class = get_model_class
        @attributes = get_model_attributes
        
        create_controller_directory
        generate_controller_file
      end

      private

      def get_model_class
        class_name.constantize
      rescue NameError
        say "Model #{class_name} not found!", :red
        exit 1
      end

      def controller_directory
        if options[:path]
          "app/controllers/#{options[:path]}"
        else
          "app/controllers"
        end
      end

      def controller_filename
        "#{file_name.pluralize}_controller.rb"
      end

      def controller_class_name
        if options[:path]
          "#{options[:path].camelize}::#{file_name.pluralize.camelize}Controller"
        else
          "#{file_name.pluralize.camelize}Controller"
        end
      end

      def path_prefix
        options[:path]&.underscore&.gsub('/', '_')
      end

      def create_controller_directory
        empty_directory controller_directory
      end

      def generate_controller_file
        template "controller.rb", "#{controller_directory}/#{controller_filename}", force: options[:force]
      end

      def get_model_attributes
        return [] unless @model_class.respond_to?(:columns)
        
        @model_class.columns.map do |column|
          {
            name: column.name,
            type: column.type,
            sql_type: column.sql_type
          }
        end.reject { |attr| %w[id created_at updated_at].include?(attr[:name]) }
      end

      def resource_name
        file_name
      end

      def plural_resource
        file_name.pluralize
      end

      def human_name
        class_name.humanize
      end

      def index_path_helper
        if path_prefix
          "#{path_prefix}_#{plural_resource}_path"
        else
          "#{plural_resource}_path"
        end
      end

      def show_path_helper
        if path_prefix
          "#{path_prefix}_#{resource_name}_path"
        else
          "#{resource_name}_path"
        end
      end

      def permitted_attributes
        @attributes.map { |attr| ":#{attr[:name]}" }.join(",\n      ")
      end
    end
  end
end