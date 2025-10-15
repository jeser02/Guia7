// ✅ Archivo: app/javascript/application.js

// Turbo y controladores principales de Rails
import "@hotwired/turbo-rails"
import "controllers"

// ✅ Importa Rails UJS (necesario para que funcionen los enlaces con method: :delete, :patch, etc.)
import Rails from "@rails/ujs"
Rails.start()

// Opcional: puedes incluir otros scripts aquí si los necesitas
console.log("✅ JavaScript cargado correctamente - UJS activo")
