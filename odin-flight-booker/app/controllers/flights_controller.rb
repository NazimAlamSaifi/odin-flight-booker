class FlightsController < ApplicationController
  def index
    @airport_options = Airport.all.map { |a| [ a.code, a.id ] }
    @flight_dates = Flight.order(:start_datetime).map { |f| [ f.start_datetime.strftime("%m/%d/%Y"), f.start_datetime.to_date ] }.uniq

    # This will ALWAYS load every flight for the bottom section
    @all_available_flights = Flight.order(:start_datetime)

    # This will ONLY load if the user actually clicked "Find flights"
    if params[:commit].present? && params[:departure_id].present? && params[:arrival_id].present? && params[:flight_date].present?
      selected_date = Date.parse(params[:flight_date])
      @search_results = Flight.where(
        departure_airport_id: params[:departure_id],
        arrival_airport_id: params[:arrival_id],
        start_datetime: selected_date.all_day
      )
    end
  end
end
