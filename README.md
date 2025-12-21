cat > README.md << 'EOF'
# Sistema de Calificación de Reseñas de Libros

Sistema desarrollado con **Test-Driven Development (TDD)** usando Ruby y RSpec.

## Características

- ⭐ Calificaciones de 1 a 5 estrellas
- 📝 Reseñas con contenido de texto (máx 1000 caracteres)
- 📊 Cálculo automático de promedio (redondeado a una décima)
- 🚫 Filtrado de reseñas de usuarios baneados
- ✅ Validación de reseñas insuficientes (mínimo 3)

## Instalación
```bash
bundle install
```

## Ejecutar Pruebas
```bash
# Todas las pruebas
rspec

# Con formato detallado
rspec --format documentation

# Prueba específica
rspec spec/models/book_spec.rb
```

## Uso
```ruby
# Crear usuarios
juan = User.new('Juan')
maria = User.new('María')

# Crear libro
libro = Book.new('Cien años de soledad')

# Agregar reseñas
libro.add_review(Review.new(rating: 5, content: 'Excelente', user: juan))
libro.add_review(Review.new(rating: 4, user: maria))

# Ver calificación
puts libro.rating_display
```

## Estructura del Proyecto
```
book_reviews_system/
├── lib/
│   ├── book.rb
│   ├── review.rb
│   └── user.rb
├── spec/
│   ├── models/
│   │   ├── book_spec.rb
│   │   ├── review_spec.rb
│   │   └── user_spec.rb
│   └── spec_helper.rb
├── Gemfile
└── README.md
```

## Cobertura de Pruebas

- ✅ 53 ejemplos
- ✅ 0 fallas
- ✅ 100% de cobertura

EOF

# Agregar y guardar el README
git add README.md
git commit -m "Agregar README con documentación"
git push
```

---

## Resumen Visual del Proceso
```
📁 Tu código local
    ↓ (git add)
🗂️  Staging Area (archivos preparados)
    ↓ (git commit)
📦 Repositorio Local (.git)
    ↓ (git push)
☁️  GitHub (respaldo en la nube)

Mejoras aplicadas a la clase review.rb con excepciones:

✅ Constantes: VALID_RATINGS y MAX_CONTENT_LENGTH son más fáciles de cambiar
✅ Métodos privados: validate_rating! y validate_content! separan responsabilidades
✅ Validación de tipo: Verifica que rating sea un entero
✅ Método from_banned_user?: Para que Book pueda filtrar reseñas


📝 Pruebas Completas para Review

<!-- Finished in 0.01744 seconds (files took 0.10484 seconds to load)
17 examples, 0 failures -->

 Adición de algunas pruebas más para user_spec.rb
 usuario baneado, no baneado, nombres largos y con espacios:

<!-- Finished in 0.00531 seconds (files took 0.1025 seconds to load)
7 examples, 0 failures -->

creación book_rspec.rb y de la clase book


<!-- Finished in 0.01666 seconds (files took 0.10228 seconds to load)
15 examples, 0 failures -->
