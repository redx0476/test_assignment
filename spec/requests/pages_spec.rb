require "rails_helper"

RSpec.describe "HTML pages", type: :request do
  describe "GET / (dashboard)" do
    it "renders recent results" do
      create(:test_result, student_name: "Ada Lovelace", subject: "Math")
      get root_path
      expect(response).to have_http_status(:ok)
      expect(response.body).to include("Dashboard").and include("Ada Lovelace")
    end

    it "renders an empty state with no data" do
      get root_path
      expect(response).to have_http_status(:ok)
      expect(response.body).to include("No test results yet")
    end
  end

  describe "GET /daily_statistics" do
    it "renders statistics grouped by date" do
      create(:daily_result_statistic, subject: "Science", date: Date.new(2026, 6, 22))
      get daily_statistics_path
      expect(response).to have_http_status(:ok)
      expect(response.body).to include("Daily Statistics").and include("Science")
    end
  end

  describe "GET /monthly_averages" do
    it "renders the averages table" do
      create(:monthly_result_average, subject: "History")
      get monthly_averages_path
      expect(response).to have_http_status(:ok)
      expect(response.body).to include("Monthly Averages").and include("History")
    end
  end
end
