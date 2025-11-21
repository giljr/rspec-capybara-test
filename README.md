
## RSpec + Capybara + Rails Blog with Devise


This project is a Rails 7 blog application with full user authentication and post management.
It uses Devise for authentication and Bootstrap 5 for styling, focusing on a clean interface and strong testing setup using RSpec and Capybara.

### ✨ Features
```
Authentication (Devise)

Sign up, login, logout

Account editing (name, email, password)

Flash messages styled with Bootstrap alerts
```
###  Navigation
```
Dynamic navbar (different links for visitors and logged-in users)

User dropdown with quick actions
```
### Blog
```
Posts belong to a User

Create, edit, and delete posts

Public index and show screens

Each post shows author and view counter
```
### Seed Data
```
Example user

Example posts linked to that user
```
### ⚙️ Setup

Clone the repository and install dependencies:
```
bundle install
```

Configure the database:
```
rails db:migrate
rails db:seed
```

Start the server:
```
rails server
```

Open in browser:
http://localhost:3000

### 📂 Project Structure

Models
```
User (Devise: name, email, password)

Post (belongs_to User)
```
Controllers
```
Custom Devise controllers (users/registrations, users/sessions)
```
Views

Customized Devise views with Bootstrap
```
Post views (index, show, new, edit)
```
UI
```
Navbar with session management

Flash messages styled with Bootstrap
```
### 🔐 Authentication Flow
`Visitors`
Can view posts (index, show)

`Logged-in Users`
Can create, edit, and delete posts

### Access account settings

Manage posts directly from the navbar dropdown
```
📖 Notes
Rails: 7.x
Devise: 4.9.2
Bootstrap: 5
Tests: RSpec + Capybara
Designed with LGPD/GDPR in mind
```
### ✍️ After Running Bundler Audit

Version Upgrade Recommendation Table

### 🚀 Next Steps
Improve post design/layout
Add pagination
Extend user profiles (avatars/bios)
Increase test coverage

### 📚 Resources

This list groups all useful links for topic-based testing.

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