defmodule CartaViva.Repo do
  use Ecto.Repo,
    otp_app: :carta_viva,
    adapter: Ecto.Adapters.Postgres
end
