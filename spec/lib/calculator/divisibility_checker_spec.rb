# frozen_string_literal: true

require 'rails_helper'

RSpec.describe Calculator::DivisibilityChecker do
  describe '.divisible?' do
    context 'when dividend is divisible by divisor' do
      it 'returns true for 10 divided by 2' do
        expect(described_class.divisible?(10, 2)).to be true
      end

      it 'returns true for 100 divided by 25' do
        expect(described_class.divisible?(100, 25)).to be true
      end

      it 'returns true for 0 divided by any non-zero number' do
        expect(described_class.divisible?(0, 5)).to be true
      end

      it 'returns true for negative numbers that are divisible' do
        expect(described_class.divisible?(-15, 3)).to be true
      end

      it 'returns true for division by negative divisor' do
        expect(described_class.divisible?(10, -2)).to be true
      end

      it 'returns true for large numbers' do
        expect(described_class.divisible?(1_000_000, 1000)).to be true
      end
    end

    context 'when dividend is not divisible by divisor' do
      it 'returns false for 10 divided by 3' do
        expect(described_class.divisible?(10, 3)).to be false
      end

      it 'returns false for 7 divided by 2' do
        expect(described_class.divisible?(7, 2)).to be false
      end

      it 'returns false for 100 divided by 7' do
        expect(described_class.divisible?(100, 7)).to be false
      end

      it 'returns false for negative numbers that are not divisible' do
        expect(described_class.divisible?(-10, 3)).to be false
      end
    end

    context 'with decimal numbers' do
      it 'returns true for 10.5 divided by 2.1' do
        expect(described_class.divisible?(10.5, 2.1)).to be true
      end

      it 'returns false for 10.5 divided by 2' do
        expect(described_class.divisible?(10.5, 2)).to be false
      end
    end

    context 'with string inputs that are valid numbers' do
      it 'returns true for string "10" divided by string "2"' do
        expect(described_class.divisible?("10", "2")).to be true
      end

      it 'returns false for string "10" divided by string "3"' do
        expect(described_class.divisible?("10", "3")).to be false
      end
    end

    context 'with invalid inputs' do
      it 'raises InvalidInputError when dividend is not a number' do
        expect { described_class.divisible?("abc", 2) }
          .to raise_error(Calculator::DivisibilityChecker::InvalidInputError, "Dividend must be a number")
      end

      it 'raises InvalidInputError when divisor is not a number' do
        expect { described_class.divisible?(10, "xyz") }
          .to raise_error(Calculator::DivisibilityChecker::InvalidInputError, "Divisor must be a number")
      end

      it 'raises InvalidInputError when divisor is zero' do
        expect { described_class.divisible?(10, 0) }
          .to raise_error(Calculator::DivisibilityChecker::InvalidInputError, "Divisor cannot be zero")
      end

      it 'raises InvalidInputError when divisor is string "0"' do
        expect { described_class.divisible?(10, "0") }
          .to raise_error(Calculator::DivisibilityChecker::InvalidInputError, "Divisor cannot be zero")
      end

      it 'raises InvalidInputError when dividend is nil' do
        expect { described_class.divisible?(nil, 2) }
          .to raise_error(Calculator::DivisibilityChecker::InvalidInputError, "Dividend must be a number")
      end

      it 'raises InvalidInputError when divisor is nil' do
        expect { described_class.divisible?(10, nil) }
          .to raise_error(Calculator::DivisibilityChecker::InvalidInputError, "Divisor must be a number")
      end

      it 'raises InvalidInputError when both inputs are invalid' do
        expect { described_class.divisible?("abc", "xyz") }
          .to raise_error(Calculator::DivisibilityChecker::InvalidInputError, "Dividend must be a number")
      end
    end

    context 'with edge cases' do
      it 'returns true when dividend equals divisor' do
        expect(described_class.divisible?(5, 5)).to be true
      end

      it 'returns true when dividend is 1 and divisor is 1' do
        expect(described_class.divisible?(1, 1)).to be true
      end

      it 'returns false when dividend is less than divisor' do
        expect(described_class.divisible?(2, 10)).to be false
      end
    end
  end
end
