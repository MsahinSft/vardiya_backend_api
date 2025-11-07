# config/initializers/cors.rb

Rails.application.config.middleware.insert_before 0, Rack::Cors do
  allow do
    # Frontend'imizin çalıştığı adrese (localhost:5173 veya 5174 vb.) izin veriyoruz.
    # Emin olmak için en yaygın Vite portlarını ekleyelim.
    origins 'http://localhost:5173', 'http://localhost:5174', 'http://localhost:5175'

    resource '*',
      headers: :any,
      methods: [:get, :post, :put, :patch, :delete, :options, :head]
  end
end