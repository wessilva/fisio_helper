json.extract! appointment, :id, :client_id, :appointment_date, :price, :paid, :created_at, :updated_at
json.url appointment_url(appointment, format: :json)
