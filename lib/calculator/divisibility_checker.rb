# frozen_string_literal: true

module Calculator
  class DivisibilityChecker
    class InvalidInputError < StandardError; end

    # Checks if the dividend is divisible by the divisor
    # @param dividend [Numeric] The number to be divided
    # @param divisor [Numeric] The number to divide by
    # @return [Boolean] true if dividend is divisible by divisor, false otherwise
    # @raise [InvalidInputError] if inputs are invalid
    def self.divisible?(dividend, divisor)
      validate_inputs!(dividend, divisor)
      
      (dividend % divisor).zero?
    end

    private_class_method def self.validate_inputs!(dividend, divisor)
      raise InvalidInputError, "Dividend must be a number" unless numeric?(dividend)
      raise InvalidInputError, "Divisor must be a number" unless numeric?(divisor)
      raise InvalidInputError, "Divisor cannot be zero" if divisor.to_f.zero?
    end

    private_class_method def self.numeric?(value)
      true if Float(value)
    rescue ArgumentError, TypeError
      false
    end
  end
end
