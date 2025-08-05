# frozen_string_literal: true

if Rails.env.development? || Rails.env.test?
  ActiveRecord::MigrationContext.new(
    ActiveRecord::Migrator.migrations_paths,
    ActiveRecord::SchemaMigration
  ).migrate
end
