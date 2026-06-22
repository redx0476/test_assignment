require "rails_helper"

RSpec.describe TestResult, type: :model do
  describe "factory" do
    it "builds a valid record" do
      expect(build(:test_result)).to be_valid
    end
  end

  describe "validations" do
    it "requires a student_name" do
      expect(build(:test_result, student_name: nil)).not_to be_valid
    end

    it "requires a subject" do
      expect(build(:test_result, subject: nil)).not_to be_valid
    end

    it "requires a recorded_at" do
      expect(build(:test_result, recorded_at: nil)).not_to be_valid
    end

    it "requires marks" do
      expect(build(:test_result, marks: nil)).not_to be_valid
    end

    describe "marks numericality" do
      it "accepts the lower boundary (0)" do
        expect(build(:test_result, marks: 0)).to be_valid
      end

      it "accepts the upper boundary (100)" do
        expect(build(:test_result, marks: 100)).to be_valid
      end

      it "rejects marks below 0" do
        expect(build(:test_result, marks: -1)).not_to be_valid
      end

      it "rejects marks above 100" do
        expect(build(:test_result, marks: 101)).not_to be_valid
      end

      it "rejects non-integer marks" do
        result = build(:test_result, marks: 50.5)
        expect(result).not_to be_valid
        expect(result.errors[:marks]).to be_present
      end
    end
  end

  describe ".recorded_on" do
    around { |example| travel_to(Time.zone.local(2026, 6, 22, 12, 0, 0)) { example.run } }

    it "returns only results recorded on the given calendar day" do
      today_morning = create(:test_result, recorded_at: Time.zone.local(2026, 6, 22, 8, 0, 0))
      today_evening = create(:test_result, recorded_at: Time.zone.local(2026, 6, 22, 23, 59, 0))
      _yesterday = create(:test_result, recorded_at: Time.zone.local(2026, 6, 21, 23, 0, 0))
      _tomorrow = create(:test_result, recorded_at: Time.zone.local(2026, 6, 23, 0, 1, 0))

      expect(described_class.recorded_on(Date.new(2026, 6, 22)))
        .to match_array([today_morning, today_evening])
    end
  end
end
