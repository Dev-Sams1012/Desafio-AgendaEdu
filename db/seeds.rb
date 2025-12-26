# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end

puts "Limpando banco..."
Achievement.destroy_all
Student.destroy_all
User.destroy_all

puts "Criando usuários..."

# Professores
teacher1 = User.create!(
  name: "Professor Carlos",
  email: "carlos@escola.com",
  role: :teacher
)

teacher2 = User.create!(
  name: "Professora Ana",
  email: "ana@escola.com",
  role: :teacher
)

teacher3 = User.create!(
  name: "Professor João",
  email: "joao@escola.com",
  role: :teacher
)

# Responsáveis
responsible1 = User.create!(
  name: "Maria Responsável",
  email: "maria@familia.com",
  role: :responsible
)

responsible2 = User.create!(
  name: "João Responsável",
  email: "joao@familia.com",
  role: :responsible
)

puts "Criando estudantes..."

student1 = Student.create!(
  name: "João Silva",
  registration_number: "MAT001",
  user: responsible1
)

student2 = Student.create!(
  name: "Ana Souza",
  registration_number: "MAT002",
  user: responsible1
)

student3 = Student.create!(
  name: "Pedro Lima",
  registration_number: "MAT003",
  user: responsible2
)

student4 = Student.create!(
  name: "Lucas Pereira",
  registration_number: "MAT004",
  user: responsible2
)

student5 = Student.create!(
  name: "Camila Santos",
  registration_number: "MAT005",
  user: responsible1
)

puts "Criando conquistas..."

Achievement.create!(
  name: "Bom comportamento",
  message: "Excelente comportamento em sala",
  points: 10,
  student: student1,
  teacher: teacher1
)

Achievement.create!(
  name: "Participação",
  message: "Participou ativamente da aula",
  points: 5,
  student: student1,
  teacher: teacher1
)

Achievement.create!(
  name: "Trabalho entregue",
  message: "Entregou o trabalho no prazo",
  points: 8,
  student: student2,
  teacher: teacher1
)

Achievement.create!(
  name: "Atividade extra",
  message: "Realizou atividade extra com excelência",
  points: 9,
  student: student3,
  teacher: teacher2
)

Achievement.create!(
  name: "Prova nota máxima",
  message: "Ganhou nota máxima na prova de matemática",
  points: 15,
  student: student4,
  teacher: teacher3
)

Achievement.create!(
  name: "Leitura exemplar",
  message: "Leitura exemplar do livro indicado",
  points: 12,
  student: student5,
  teacher: teacher2
)

Achievement.create!(
  name: "Ajuda ao colega",
  message: "Ajudou um colega a entender o conteúdo",
  points: 7,
  student: student2,
  teacher: teacher2
)

Achievement.create!(
  name: "Atividade complementar",
  message: "Fez atividade complementar com dedicação",
  points: 6,
  student: student3,
  teacher: teacher3
)

A = Achievement.create!(
  name: "Projetos de ciências",
  message: "Excelente apresentação no projeto de ciências",
  points: 14,
  student: student4,
  teacher: teacher1
)

A.update!(points: 15)

puts "Seed finalizado com sucesso!"
