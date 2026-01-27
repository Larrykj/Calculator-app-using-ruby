# frozen_string_literal: true

require 'rails_helper'

RSpec.describe "Divisibility API", type: :request do
  describe "POST /divisibility/check" do
    context "when numbers are divisible" do
      it "returns true for 10 divided by 2" do
        post '/divisibility/check', params: { dividend: 10, divisor: 2 }
        
        expect(response).to have_http_status(:ok)
        expect(JSON.parse(response.body)).to eq({ "divisible" => true })
      end

      it "returns true for 100 divided by 25" do
        post '/divisibility/check', params: { dividend: 100, divisor: 25 }
        
        expect(response).to have_http_status(:ok)
        expect(JSON.parse(response.body)).to eq({ "divisible" => true })
      end

      it "returns true for negative numbers" do
        post '/divisibility/check', params: { dividend: -15, divisor: 3 }
        
        expect(response).to have_http_status(:ok)
        expect(JSON.parse(response.body)).to eq({ "divisible" => true })
      end

      it "returns true for string inputs that are valid numbers" do
        post '/divisibility/check', params: { dividend: "10", divisor: "2" }
        
        expect(response).to have_http_status(:ok)
        expect(JSON.parse(response.body)).to eq({ "divisible" => true })
      end

      it "returns true for 0 divided by any non-zero number" do
        post '/divisibility/check', params: { dividend: 0, divisor: 5 }
        
        expect(response).to have_http_status(:ok)
        expect(JSON.parse(response.body)).to eq({ "divisible" => true })
      end
    end

    context "when numbers are not divisible" do
      it "returns false for 10 divided by 3" do
        post '/divisibility/check', params: { dividend: 10, divisor: 3 }
        
        expect(response).to have_http_status(:ok)
        expect(JSON.parse(response.body)).to eq({ "divisible" => false })
      end

      it "returns false for 7 divided by 2" do
        post '/divisibility/check', params: { dividend: 7, divisor: 2 }
        
        expect(response).to have_http_status(:ok)
        expect(JSON.parse(response.body)).to eq({ "divisible" => false })
      end

      it "returns false for 100 divided by 7" do
        post '/divisibility/check', params: { dividend: 100, divisor: 7 }
        
        expect(response).to have_http_status(:ok)
        expect(JSON.parse(response.body)).to eq({ "divisible" => false })
      end
    end

    context "with invalid inputs" do
      it "returns error when dividend is not a number" do
        post '/divisibility/check', params: { dividend: "abc", divisor: 2 }
        
        expect(response).to have_http_status(:unprocessable_entity)
        json_response = JSON.parse(response.body)
        expect(json_response).to have_key("error")
        expect(json_response["error"]).to eq("Dividend must be a number")
      end

      it "returns error when divisor is not a number" do
        post '/divisibility/check', params: { dividend: 10, divisor: "xyz" }
        
        expect(response).to have_http_status(:unprocessable_entity)
        json_response = JSON.parse(response.body)
        expect(json_response).to have_key("error")
        expect(json_response["error"]).to eq("Divisor must be a number")
      end

      it "returns error when divisor is zero" do
        post '/divisibility/check', params: { dividend: 10, divisor: 0 }
        
        expect(response).to have_http_status(:unprocessable_entity)
        json_response = JSON.parse(response.body)
        expect(json_response).to have_key("error")
        expect(json_response["error"]).to eq("Divisor cannot be zero")
      end

      it "returns error when dividend is missing" do
        post '/divisibility/check', params: { divisor: 2 }
        
        expect(response).to have_http_status(:unprocessable_entity)
        json_response = JSON.parse(response.body)
        expect(json_response).to have_key("error")
        expect(json_response["error"]).to eq("Dividend must be a number")
      end

      it "returns error when divisor is missing" do
        post '/divisibility/check', params: { dividend: 10 }
        
        expect(response).to have_http_status(:unprocessable_entity)
        json_response = JSON.parse(response.body)
        expect(json_response).to have_key("error")
        expect(json_response["error"]).to eq("Divisor must be a number")
      end

      it "returns error when both parameters are missing" do
        post '/divisibility/check', params: {}
        
        expect(response).to have_http_status(:unprocessable_entity)
        json_response = JSON.parse(response.body)
        expect(json_response).to have_key("error")
      end
    end

    context "with edge cases" do
      it "handles decimal numbers" do
        post '/divisibility/check', params: { dividend: 10.5, divisor: 2.1 }
        
        expect(response).to have_http_status(:ok)
        expect(JSON.parse(response.body)).to eq({ "divisible" => true })
      end

      it "handles when dividend equals divisor" do
        post '/divisibility/check', params: { dividend: 5, divisor: 5 }
        
        expect(response).to have_http_status(:ok)
        expect(JSON.parse(response.body)).to eq({ "divisible" => true })
      end

      it "handles large numbers" do
        post '/divisibility/check', params: { dividend: 1_000_000, divisor: 1000 }
        
        expect(response).to have_http_status(:ok)
        expect(JSON.parse(response.body)).to eq({ "divisible" => true })
      end

      it "handles negative divisor" do
        post '/divisibility/check', params: { dividend: 10, divisor: -2 }
        
        expect(response).to have_http_status(:ok)
        expect(JSON.parse(response.body)).to eq({ "divisible" => true })
      end
    end

    context "content type and headers" do
      it "returns JSON content type" do
        post '/divisibility/check', params: { dividend: 10, divisor: 2 }
        
        expect(response.content_type).to match(/application\/json/)
      end
    end
  end
end
