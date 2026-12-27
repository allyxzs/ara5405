require "spec"
require "../src/ara5405"

describe Ara5405 do
  it "identifies itself in three languages" do
    Ara5405.summary("en").should contain("ARA 5405")
    Ara5405.summary("pt").should contain("ARA 5405")
    Ara5405.summary("es").should contain("ARA 5405")
  end

  it "has ideas in EN, PT and ES" do
    Ara5405::IDEAS.size.should eq(4)
    Ara5405::IDEAS.each do |idea|
      idea["en"].empty?.should be_false
      idea["pt"].empty?.should be_false
      idea["es"].empty?.should be_false
    end
  end

  it "computes budget, tasks and RSVPs" do
    Ara5405.budget_total([10.0, 2.5]).should eq(12.5)
    tasks = [Ara5405::Task.new("a", true), Ara5405::Task.new("b")]
    Ara5405.tasks_done(tasks).should eq(1)
    guests = [Ara5405::Guest.new("Ana", 1, true), Ara5405::Guest.new("Bob", 2)]
    Ara5405.confirmed_count(guests).should eq(1)
    Ara5405.guests_at_table(guests, 2).size.should eq(1)
  end

  it "counts down and sorts moments" do
    today = Time.utc(2026, 12, 24)
    Ara5405.countdown_days(today, today + 7.days).should eq(7)
    moments = [Ara5405::Moment.new("20:00", "toast"), Ara5405::Moment.new("19:00", "arrival")]
    Ara5405.sorted_moments(moments).first.note.should eq("arrival")
  end

  it "searches ideas and states privacy in three languages" do
    Ara5405.search_ideas("", "en").size.should eq(4)
    Ara5405.privacy_note("en").should contain("device")
    Ara5405.privacy_note("pt").should contain("aparelho")
    Ara5405.privacy_note("es").should contain("dispositivo")
  end
end
