class Api::V1::EarthquakeReportsController < ApplicationController
  def create
    report = EarthquakeReport.create!(report_params)
    ProcessEarthquakeReportJob.perform_later(report.id)
    render json: { id: report.id, status: 'processing' }, status: :created
  end

  private

  def report_params
    params.require(:earthquake_report).permit(:name, :magnitude)
  end
end
