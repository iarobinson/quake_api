require 'rails_helper'

RSpec.describe EarthquakeReport, type: :model do
  it "is valid with valid attributes" do
    report = build(:earthquake_report)
    expect(report).to be_valid
  end
end
