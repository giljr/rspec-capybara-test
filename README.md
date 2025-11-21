# RSpec + Capybara + Rails Blog com Devise

<!-- Pipeline Badge -->

[![test: passed](https://git.sefin.ro.gov.br/rails/rspec-capybara-test/badges/master/pipeline.svg?ignore_skipped=true)](https://git.sefin.ro.gov.br/rails/rspec-capybara-test/-/commits/master) [![Ruby](https://img.shields.io/badge/ruby-3.2.2-red?logo=ruby&logoColor=white)](https://www.ruby-lang.org/) [![Rails](https://img.shields.io/badge/rails-7.1.5.2-blue?logo=rubyonrails&logoColor=white)](https://rubyonrails.org/)

Este projeto é uma **aplicação de blog em Rails 7** com **autenticação completa de usuários** e **gerenciamento de posts**.  
Ele utiliza **Devise** para autenticação e **Bootstrap 5** para estilização, com foco em uma interface limpa e testes robustos usando **RSpec** e **Capybara**.

---

## ✨ Funcionalidades

- **Autenticação (Devise)**
  - Cadastro, login e logout
  - Edição de conta (nome, e-mail, senha)
  - Mensagens flash com alerts do Bootstrap
- **Navegação**
  - Navbar dinâmica (links diferentes para usuários autenticados ou visitantes)
  - Dropdown do usuário com ações rápidas
- **Blog**
  - Posts pertencem a um Usuário
  - Criar, editar e excluir posts
  - Páginas públicas de `index` e `show`
  - Cada post exibe **autor** e **contador de visualizações**
- **Seed de Dados**
  - Usuário de exemplo
  - Posts de exemplo vinculados a este usuário

---

## ⚙️ Configuração

1. Clone o repositório e instale as dependências:
   ```bash
   bundle install
   ```
   Configure o banco de dados:

```bash
rails db:migrate
rails db:seed
```

Inicie o servidor:

```bash
rails server
```

Abra no navegador:
http://localhost:3000

## 📂 Estrutura do Projeto

#### Models

```bash
User (Devise: nome, e-mail, senha)

Post (pertence a User)
```

Controllers

```bash
Controllers customizados do Devise (users/registrations, users/sessions)
```

#### Views

```bash
Views do Devise personalizadas com Bootstrap

Views de posts (index, show, new, edit)
```

#### UI

```bash
Navbar com gerenciador de sessão

Mensagens flash estilizadas com Bootstrap
```

## 🔐 Fluxo de Autenticação

#### Visitantes

```bash
Podem visualizar posts (index, show)
```

#### Usuários logados

```bash
Podem criar, editar e excluir posts

Acessar configurações de conta

Gerenciar posts diretamente pelo dropdown do navbar
```

## 📖 Notas

```
Rails: 7.x

Devise: 4.9.2

Bootstrap: 5

Testes: RSpec + Capybara

Projetado considerando LGPD/GDPR
```

## ✍️ Após rodar o Bundler Audit

- [Tabela Comparativa de Atualização de Versões](docs/imgs/bundler-audit/bundler_audit_recommendation.md)

## 🚀 Próximos Passos

```
Melhorar design e layout dos posts

Adicionar paginação

Estender perfis de usuários (avatars/bios)

Ampliar cobertura de testes
```

## 📚 Recursos

Esta lista agrupa todos os links úteis para testes por matéria.

#### 📚 Capybara

- [Capybara HomePage](https://github.com/teamcapybara/capybara)
- [Capybara Git](http://teamcapybara.github.io/capybara/)
- [Factory Bot - Pure ruby](https://github.com/thoughtbot/factory_bot)
- [Factory Bot - Rails](https://github.com/thoughtbot/factory_bot_rails)
- [Devise Plus Capybara Guide](https://github.com/heartcombo/devise/wiki/How-To:-Test-with-Capybara)

---

#### 📚 RSpec

- [Request Spec](https://rspec.info/features/6-0/rspec-rails/request-specs/request-spec/)
- [Feature Spec](https://rspec.info/features/6-0/rspec-rails/feature-specs/feature-spec/)
- [RSpec- Expectations](https://github.com/waterlink/rspec-json_expectations)
- [JSON Schema](https://json-schema.org/)
- [JsonMatchers](https://github.com/thoughtbot/json_matchers)

---

#### 📚 Documentation

- [RSpec Configuration Docs](https://rubydoc.info/gems/rspec-core/RSpec/Core/Configuration)
- [RSpec Zero Monkey Patching Mode](https://rspec.info/features/3-12/rspec-core/configuration/zero-monkey-patching-mode/)
- [RSpec Rails Features](https://rspec.info/features/8-0/rspec-rails)
- [Rails Guide – Content Security Policy](https://guides.rubyonrails.org/security.html#content-security-policy-header)
- [Rails I18n Guide](https://guides.rubyonrails.org/i18n.html)
- [Rails Routing Guide](https://guides.rubyonrails.org/routing.html)
- [Rails Guide – ActiveModel Secure Password](https://guides.rubyonrails.org/active_model_basics.html#securepassword)
- [Rails Guide – Active Storage Variants](https://guides.rubyonrails.org/active_storage_overview.html#transforming-images)
- [Rails Guide – Debugging with the debug gem](https://guides.rubyonrails.org/debugging_rails_applications.html#debugging-with-the-debug-gem)
- [Rails DevContainer Guide](https://guides.rubyonrails.org/getting_started_with_devcontainer.html)
- [Robots.txt Documentation](https://www.robotstxt.org/robotstxt.html)
- [Docker Docs – .dockerignore](https://docs.docker.com/engine/reference/builder/#dockerignore-file)
- [Git Attributes Documentation](https://git-scm.com/docs/gitattributes)
- [GitHub Help – Ignoring Files](https://help.github.com/articles/ignoring-files)

---

#### 💎 Gems and Libraries

- [RubyGems Source](https://rubygems.org)
- [RSpec Rails](https://github.com/rspec/rspec-rails)
- [Rails Web Console](https://github.com/rails/web-console)
- [FactoryBot GitHub](https://github.com/thoughtbot/factory_bot/)
- [WebMock GitHub](https://github.com/bblimke/webmock)
- [VCR – Filter Sensitive Data Docs](https://benoittgt.github.io/vcr/#/configuration/filter_sensitive_data)
- [FactoryBot Videos – Thoughtbot Upcase](https://thoughtbot.com/upcase/videos/factory-bot)
- [Brakeman Scanner](https://brakemanscanner.org/)
- [Rubocop Rails Omakase](https://github.com/rails/rubocop-rails-omakase/)

---

#### 🌐 APIs

- [JSONPlaceholder API – Post 1](https://jsonplaceholder.typicode.com/posts/1)

#### 👀️ Tutorials

- [Ruby on Rails - TDD com Ruby on Rails, RSpec e Capybara](https://sefinro.udemy.com/course/rails-tdd)

- [How I learned to test my Rails applications, Part 4: Controller specs](https://everydayrails.com/2012/04/07/testing-series-rspec-controllers.html)
- [Meaning for attributes_for in FactoryGirl and Rspec Testing](https://stackoverflow.com/questions/13150272/meaning-for-attributes-for-in-factorygirl-and-rspec-testing)
- [Devise in Blog Tutorial](https://medium.com/jungletronics/a-rails-blog-in-vs-code-devise-47532d9f5e0f)

## Screenshots

| Root Page                               | Posts Page                                |
| --------------------------------------- | ----------------------------------------- |
| ![Root Page](docs/imgs/1_root_page.png) | ![Posts Page](docs/imgs/2_posts_page.png) |

| Log In Page                                 | Sign Up Page                                  |
| ------------------------------------------- | --------------------------------------------- |
| ![Log In Page](docs/imgs/3_log_in_page.png) | ![Sign Up Page](docs/imgs/4_sign_up_page.png) |

| Signed Up Page                                    | Forgot Password Page                                          |
| ------------------------------------------------- | ------------------------------------------------------------- |
| ![Signed Up Page](docs/imgs/5_signed_up_page.png) | ![Forgot Password Page](docs/imgs/6_forget_password_page.png) |

| Change Password Page                                          | Edit User Page                                    |
| ------------------------------------------------------------- | ------------------------------------------------- |
| ![Change Password Page](docs/imgs/7_change_password_page.png) | ![Edit User Page](docs/imgs/8_edit_user_page.png) |

## Authors

- [@giljr](https://github.com/giljr/jp_rspec_tdd_rails8)

## License

[SEFIN-RO]()
