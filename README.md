# Sistema de Gamificação para Educação - API

Este é o backend de um **sistema de gamificação** onde professores podem atribuir pontos e recompensas aos alunos com base em seu desempenho acadêmico.

Os responsáveis pelos alunos podem **acompanhar o progresso** e as conquistas de seus dependentes.

Os professores, além de **atribuir pontos**, podem visualizar um ranking geral e um ranking específico para os alunos que eles atribuíram conquistas.

## Motivação

Este projeto foi desenvolvido como desafio do processo seletivo para Estagiário Tech da **AgendaEdu**.

O que me motivou a criar este sistema ( mesmo que básico e com funcionalidades limitadas ) foi a oportunidade de aprender e aplicar conceitos de desenvolvimento web com **Ruby on Rails**.

Além disso, a ideia de um sistema de gamificação surgiu de experiências pessoais durante meu primeiro semestre na faculdade, quando utilizei um certo sistema de tarefas, que recompensava pela conclusão de atividades, o que me ajudou a manter o foco e a **motivação** nos estudos.

Em resumo, quis trazer essa ideia para a AgendaEdu pois acredito que se encaixa nos pilares fundamentais da empresa:

> **Somos escola, somos família, somos propósito.**

## Tecnologia Utilizada

    Ruby on Rails

## Endpoints Disponíveis

Foram preparados para suportar respostas no formato `.json`, visando a integração futura com frameworks de frontend, como **React**, que é utilizado na empresa.

### Alunos (Students)

- `GET /students`: Lista todos os alunos e seus pontos totais.

- `GET /students/:id`: Detalhes de um aluno específico e seu histórico de conquistas.

- `GET /students/ranking`: Retorna o ranking de alunos ordenado por pontos totais.

- `GET /students/ranking?user_id=k`: Retorna o ranking de alunos ordenado por pontos dados por um professor específico ( _com id = k_ ).

### Conquistas (Achievements)

- `GET /achievements/new`: Formulário para criar uma nova conquista.

- `POST /achievements`: Cria uma nova conquista.

- `GET /achievements/:id/edit`: Formulário para editar uma conquista existente.

- `PATCH /achievements/:id`: Atualiza uma conquista existente.

- `PATCH /achievements/:id/mark_as_seen`: Marca uma conquista como "vista" pelo responsável.

- `DELETE /achievements/:id`: Remove uma conquista e atualiza automaticamente os pontos do aluno.

## Regras de Acesso e Segurança

O sistema implementa permissões específicas para garantir a integridade dos dados:

- Professores:
  - Podem criar, editar e excluir apenas as conquistas que eles mesmos atribuíram.
  - Podem visualizar as conquistas dadas por outros professores.
  - Podem checar se o responsável do aluno visualizou as conquistas dadas.

- Responsáveis:
  - Podem visualizar apenas os dados de seus respectivos dependentes e marcar conquistas como "vistas".

- API Robusta: Tentativas de acesso não autorizado retornam status HTTP corretamente, como:
  - `403 - Forbidden`: Quando um usuário tenta acessar ou modificar dados sem permissão adequada.
  - `404 - Not Found`: Quando um recurso solicitado não existe ou não está acessível para o usuário.
  - `422 - Unprocessable Entity`: Quando há erros de validação nos dados enviados.
  - `401 - Unauthorized`: Quando um usuário não está autenticado.

## Como rodar a aplicação

1. Pré-requisitos:

    O Ruby e o framework Ruby on Rails devem estar instalados na sua máquina.

    Para o Ruby, verifique com:

    ```bash
    ruby -v
    ```

    E para o Ruby on Rails verifique com:

    ```bash
    rails -v
    ```

2. Clone o repositório:

   ```bash
   git clone https://github.com/Dev-Sams1012/Desafio-AgendaEdu
   ```

3. Navegue até o diretório do projeto:

   ```bash
   cd Desafio-AgendaEdu
   ```

4. Instale as dependências:

   ```bash
   bundle install
   ```

5. Configure o banco de dados:

   ```bash
    rails db:prepare
    ```

6. Inicie o servidor:

    ```bash
    rails server
    ```

7. Para finalizar o servidor:

    ```bash
    ctrl + c
    ```

    E confirme com:

    ```bash
    s
    ```

A API estará disponível em `http://localhost:3000`.

A página de index ( página inicial ) pode ser acessada em `http://localhost:3000/students`.
