class ProcessEarthquakeReportJob < ApplicationJob
  queue_as :default

  def perform(report_id)
    report = EarthquakeReport.find(report_id)
    p "Processing earthquake: #{report.name}, Magnitude: #{report.magnitude}"
    # TODO: Trigger alerts, save logs, etc.
  end
end
