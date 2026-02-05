json.extract! client, :id, :name, :cpf, :phone, :contract_type, :created_at, :updated_at
json.url client_url(client, format: :json)
