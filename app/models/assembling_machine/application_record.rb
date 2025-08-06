module AssemblingMachine
  def self.table_name_prefix
    "am_"
  end

  class ApplicationRecord < ActiveRecord::Base
    self.abstract_class = true
  end
end
