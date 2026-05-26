require 'rspec'

class VehicleRegistry
  def initialize
    @registrations =  {
        "AB01 CDE" =>  {
        "registration" => "AB01 CDE",
        "year" => "2001",
        "vehicle_id" => "12345"
      },
      "FG02 HJK" => {
        "registration" => "FG02 HJK",
        "year" => "2002",
        "vehicle_id" => "67890"
      },
      "L33T H4X0R" => {
        "registration" => "L33T H4X0R",
        "year" => "2022",
        "vehicle_id" => ""
      }
    }
  end

  def total_registrations
    @registrations.count
  end

  def return_vehicle_id(registration)
    puts "Registration #{registration} not found" unless @registrations.key?(registration)
    @registrations.dig(registration, "vehicle_id")
  end

  end




v = VehicleRegistry.new

RSpec.describe VehicleRegistry do

  describe "#total_registrations" do
    it "returns the total number of registrations" do
      expect(registry.total_registrations).to eq(3)
    end
  end

  describe "#return_vehicle_id" do
    context "when the registration exists" do
      it "returns the vehicle id" do
        expect(registry.return_vehicle_id("AB01 CDE")).to eq("12345")
      end

      it "returns an empty string if vehicle id is empty" do
        expect(registry.return_vehicle_id("L33T H4X0R")).to eq("")
      end
    end

  end
end


