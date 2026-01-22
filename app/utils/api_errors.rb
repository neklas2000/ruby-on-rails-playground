# frozen_string_literal: true

class ApiErrors
  @errors = {
    409 => {
      1 => {
        message: ->(options: {}) { p "The email '#{options["email_address"]}' is already registered." },
        description: ->(options: {}) { p nil }
      }
    }
  }

  class << self
    attr_accessor :errors
  end

  def self.retrieve_error(status_code, error_code, options: {})
    unless ApiErrors.errors.has_key?(status_code)
      raise ::ArgumentError, "There is no error for status_code #{status_code}"
    end

    specific_errors = ApiErrors.errors[status_code]

    unless specific_errors.has_key?(error_code)
      raise ::ArgumentError, "There is no error for error_code #{error_code}"
    end

    error = specific_errors[error_code]

    {
      message: error[:message].call(options: options),
      description: error[:description].call(options: options)
    }
  end
end
