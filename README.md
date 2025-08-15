# Rails CRUD Generators

A Rails gem that provides generators for creating index/show views and full CRUD controllers with support for namespaced paths and modern Rails 8 conventions.

## Installation

Add this line to your application's Gemfile:

```ruby
gem 'crudy_generators'
```

And then execute:

```bash
bundle install
```

## Usage

### Generate Views

Generate index and show views for a model:

```bash
# Standard views
rails generate crud_views User

# Namespaced views  
rails generate crud_views Location --path admin

# API views
rails generate crud_views Product --path api/v1

# Force overwrite existing files
rails generate crud_views User --force
```

### Generate Controllers

Generate a full CRUD controller:

```bash
# Standard controller
rails generate crud_controller User

# Namespaced controller
rails generate crud_controller Location --path admin

# API controller  
rails generate crud_controller Product --path api/v1

# Force overwrite existing files
rails generate crud_controller User --force
```

## Features

- **Modern Rails 8 conventions** - Uses `params.expect(:id)`, proper status codes, and `destroy!`
- **Tailwind CSS styling** - Beautiful, responsive views out of the box
- **Namespace support** - Generate admin, API, or custom namespaced resources
- **Smart attribute detection** - Automatically handles different data types
- **Association awareness** - Displays model relationships in views
- **Strong parameters** - Auto-generates permit lists from model attributes

## Generated Files

### Views
- Modern Tailwind CSS styling
- Responsive design with proper empty states
- Smart attribute display based on data types
- Association links for related models

### Controllers  
- Full CRUD actions (index, show, new, edit, create, update, destroy)
- Before actions and strong parameters
- Proper error handling and redirects
- Rails 8 best practices

## License

The gem is available as open source under the [MIT License](https://opensource.org/licenses/MIT).
