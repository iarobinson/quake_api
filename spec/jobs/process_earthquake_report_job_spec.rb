require 'rails_helper'

RSpec.describe ProcessEarthquakeReportJob, type: :job do
  let(:report) { create(:earthquake_report, name: "Test Quake", magnitude: 5.5) }

  describe "#perform" do
    it "logs the correct message" do
      expect {
        described_class.perform_now(report.id)
      }.to output(/Processing earthquake: Test Quake, Magnitude: 5.5/).to_stdout
    end
  end

  describe "enqueuing the job" do
    it "queues the job using perform_later" do
      ActiveJob::Base.queue_adapter = :test
      expect {
        described_class.perform_later(report.id)
      }.to have_enqueued_job.with(report.id)
    end
  end

  it "processes an earthquake report" do
    report = create(:earthquake_report)
    expect {
      described_class.perform_now(report.id)
  }.to output(/Processing earthquake: #{report.name}, Magnitude: #{report.magnitude}/).to_stdout
  end
end
