module Owners
  module DeviseOverrides
    module Lockable
      extend ActiveSupport::Concern

      class_methods do
        # List of strategies that are enabled/supported if :both is used.
        BOTH_STRATEGIES = [ :time, :email, :mobile_number, :country_code ]

        def required_fields(klass)
          attributes = []
          attributes << :failed_attempts if klass.lock_strategy_enabled?(:failed_attempts)
          attributes << :locked_at if klass.unlock_strategy_enabled?(:time)
          attributes << :unlock_token if klass.unlock_code_needed?

          attributes
        end

        def unlock_code_needed?
          unlock_strategy_enabled?.in?(%i[email country_code mobile_number])
        end
      end

      # Instance methods

      def lock_access!(opts = {})
        self.locked_at = Time.now.utc

        if  unlock_code_needed? && opts.fetch(:send_instructions, true)
          send_unlock_instructions
        else
          save(validate: false)
        end
      end
    end
  end
end
