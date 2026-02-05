class Client < ApplicationRecord
    has_many :appointments, dependent: :destroy

  # Define os nomes para os números do banco
  enum :contract_type, { particular: 0, convenio: 1, cortesia: 2, pacote: 3 }
end
