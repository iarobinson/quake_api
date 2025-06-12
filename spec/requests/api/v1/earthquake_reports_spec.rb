require 'rails_helper'

RSpec.describe "Api::V1::EarthquakeReports", type: :request do
  describe "POST /api/v1/earthquake_reports" do
    it "creates an earthquake report and enqueues a job" do
      ActiveJob::Base.queue_adapter = :test

      expect {
        post "/api/v1/earthquake_reports", params: {
          earthquake_report: {
            name: "Sierra Quake",
            magnitude: 7.2
          }
        }, as: :json
      }.to change(EarthquakeReport, :count).by(1)

      expect(response).to have_http_status(:created)
      expect(ProcessEarthquakeReportJob).to have_been_enqueued
    end
  end
end
