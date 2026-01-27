# frozen_string_literal: true

class DivisibilityController < ApplicationController
  # POST /divisibility/check
  # Params:
  #   - dividend: the number to be divided
  #   - divisor: the number to divide by
  # Returns:
  #   - JSON with result (true/false) or error message
  def check
    dividend = params[:dividend]
    divisor = params[:divisor]

    result = Calculator::DivisibilityChecker.divisible?(dividend, divisor)
    
    render json: { divisible: result }, status: :ok
  rescue Calculator::DivisibilityChecker::InvalidInputError => e
    render json: { error: e.message }, status: :unprocessable_entity
  rescue StandardError => e
    render json: { error: "An unexpected error occurred: #{e.message}" }, status: :internal_server_error
  end
end
