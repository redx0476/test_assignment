require "rails_helper"

RSpec.describe MonthlyResultAverage, type: :model do
  it "has a valid factory" do
    expect(build(:monthly_result_average)).to be_valid
  end

  describe "validations" do
    %i[subject period avg_daily_high avg_daily_low result_count days_used].each do |field|
      it "requires #{field}" do
        expect(build(:monthly_result_average, field => nil)).not_to be_valid
      end
    end

    it "is unique per [subject, period]" do
      create(:monthly_result_average, subject: "Math", period: Date.new(2026, 6, 15))
      dup = build(:monthly_result_average, subject: "Math", period: Date.new(2026, 6, 15))
      expect(dup).not_to be_valid
    end

    it "allows the same subject for a different period" do
      create(:monthly_result_average, subject: "Math", period: Date.new(2026, 6, 15))
      other = build(:monthly_result_average, subject: "Math", period: Date.new(2026, 7, 13))
      expect(other).to be_valid
    end
  end
end
