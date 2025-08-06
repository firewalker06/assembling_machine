module AssemblingMachine
  class Feed < ApplicationRecord
    default_scope { where(tag: name.demodulize) }
  end
end
