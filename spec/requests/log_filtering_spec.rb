# frozen_string_literal: true

require "rails_helper"

RSpec.describe "log filtering", type: :request do
  include_context "with a logged in user"

  def capture_sql_log
    output = StringIO.new
    original_logger = ActiveRecord::Base.logger
    ActiveRecord::Base.logger = ActiveSupport::Logger.new(output, level: :debug)
    yield
    output.string
  ensure
    ActiveRecord::Base.logger = original_logger
  end

  it "does not write access tokens to the SQL log" do
    log = capture_sql_log { get "/categories", headers: headers }

    expect(response).to be_successful
    expect(log).to include("oauth_access_tokens")
    expect(log).to include("[FILTERED]")
    expect(log).not_to include(token)
  end

  it "filters credentials from request parameters" do
    filter = ActiveSupport::ParameterFilter.new(Rails.application.config.filter_parameters)
    params = {username: "me@example.com", email: "me@example.com", password: "pw", token: "abc"}

    expect(filter.filter(params).values).to all(eq("[FILTERED]"))
  end
end
