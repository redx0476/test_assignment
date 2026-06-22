require "rails_helper"

RSpec.describe DailyResultStatistic, type: :model do
  describe "factory" do
    it "builds a valid record" do
      expect(build(:daily_result_statistic)).to be_valid
    end
  end

  describe "validations" do
    %i[date subject daily_low daily_high result_count].each do |field|
      it "requires #{field}" do
        expect(build(:daily_result_statistic, field => nil)).not_to be_valid
      end
    end

    it "is unique per [date, subject]" do
      create(:daily_result_statistic, date: Date.new(2026, 6, 22), subject: "Math")
      dup = build(:daily_result_statistic, date: Date.new(2026, 6, 22), subject: "Math")
      expect(dup).not_to be_valid
    end

    it "allows the same subject on a different date" do
      create(:daily_result_statistic, date: Date.new(2026, 6, 22), subject: "Math")
      other = build(:daily_result_statistic, date: Date.new(2026, 6, 23), subject: "Math")
      expect(other).to be_valid
    end

    it "rejects a daily_low greater than daily_high" do
      expect(build(:daily_result_statistic, daily_low: 90, daily_high: 10)).not_to be_valid
    end

    it "allows daily_low equal to daily_high (a single result / a tie)" do
      expect(build(:daily_result_statistic, daily_low: 70, daily_high: 70)).to be_valid
    end
  end

  describe "scopes" do
    it ".recent_first orders by date descending" do
      old = create(:daily_result_statistic, date: Date.new(2026, 6, 20), subject: "Math")
      new = create(:daily_result_statistic, date: Date.new(2026, 6, 22), subject: "Math")
      expect(described_class.recent_first.to_a).to eq([new, old])
    end
  end
end
