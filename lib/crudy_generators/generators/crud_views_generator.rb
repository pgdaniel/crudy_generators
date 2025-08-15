require 'rails/generators'
require 'rails/generators/named_base'

module CrudyGenerators
  module Generators
    class CrudViewsGenerator < Rails::Generators::NamedBase
      source_root File.expand_path('templates', __dir__)
      
      class_option :path, type: :string, desc: "Custom path for views (e.g., admin/users)"
      class_option :force, type: :boolean, default: false, desc: "Overwrite existing files"

      def generate_views
        @model_class = get_model_class
        @attributes = get_model_attributes
        @associations = get_model_associations
        
        create_view_directory
        generate_index_view
        generate_show_view
      end

      private

      def get_model_class
        class_name.constantize
      rescue NameError
        say "Model #{class_name} not found!", :red
        exit 1
      end

      def view_directory
        if options[:path]
          "app/views/#{options[:path]}"
        else
          "app/views/#{file_name.pluralize}"
        end
      end

      def controller_path
        if options[:path]
          options[:path]
        else
          file_name.pluralize
        end
      end

      def path_prefix
        controller_path.gsub('/', '_')
      end

      def create_view_directory
        empty_directory view_directory
      end

      def generate_index_view
        template "index.html.erb", "#{view_directory}/index.html.erb", force: options[:force]
      end

      def generate_show_view
        template "show.html.erb", "#{view_directory}/show.html.erb", force: options[:force]
      end

      def get_model_attributes
        return [] unless @model_class.respond_to?(:columns)
        
        @model_class.columns.map do |column|
          {
            name: column.name,
            type: column.type,
            sql_type: column.sql_type,
            human_name: column.name.humanize
          }
        end.reject { |attr| attr[:name] == 'id' }
      end

      def get_model_associations
        associations = {}
        
        if @model_class.respond_to?(:reflect_on_all_associations)
          [:belongs_to, :has_one, :has_many, :has_and_belongs_to_many].each do |association_type|
            associations[association_type] = @model_class.reflect_on_all_associations(association_type).map(&:name)
          end
        end
        
        associations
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

      def new_path_helper
        if options[:path]
          "new_#{path_prefix.singularize}_path"
        else
          "new_#{resource_name}_path"
        end
      end

      def show_path_helper
        if options[:path]
          "#{path_prefix.singularize}_path"
        else
          "#{resource_name}_path"
        end
      end

      def index_path_helper
        if options[:path]
          "#{path_prefix}_path"
        else
          "#{plural_resource}_path"
        end
      end

      def edit_path_helper
        if options[:path]
          "edit_#{path_prefix.singularize}_path"
        else
          "edit_#{resource_name}_path"
        end
      end
    end
  end
end