class ApplicationRecord < ActiveRecord::Base
  primary_abstract_class

  include Compony::ModelMixin
  include Anchormodel::ModelMixin

  # Ransack 6 requires every searched model to allowlist its associations. Compony::ModelMixin only provides
  # `ransackable_attributes`, so no association is searchable unless a model overrides this.
  def self.ransackable_associations(_auth_object = nil) = []
end
