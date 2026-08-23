class BookingsController < ApplicationController
  def new
    # 1. Find the flight selectde
    @flight = Flight.find(params[:flight_id])

    # 2. new Empty booking
    @booking = Booking.new

    # 3. how mant psng are slected
    passenger_count = params[:passengers].to_i

    # 4. exact same number of empty psng
    passenger_count.times { @booking.passengers.build }
  end
end
