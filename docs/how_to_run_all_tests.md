### 🧪 Execução Inteligente de Testes no Rails
### 1 . RSpec + Capybara + Selenium
Rodando tudo com eficiência
🚀 Comandos executados
```bash
bin/rspec --exclude-pattern "spec/features/*"
bin/rspec spec/features/forgot_password_spec.rb
bin/rspec spec/features/users_cannot_delete_others_posts_spec.rb
bin/rspec spec/features/posts_spec.rb
```
🎯 Por que isso existe?

Porque testes de features (Capybara + Selenium) são:
```
🐢 os mais lentos,

💥 os que mais quebram por causa de drivers e browsers,

⏳ e os que você quer rodar por último.
```
O primeiro comando roda tudo, exceto a pasta de features — garantindo velocidade e estabilidade.

Ele cobre:
```
controllers

models

requests

helpers

jobs

matchers

mailers

… tudo que não depende de navegador
```
### 2. 📂 Depois disso… rodamos cada categoria separadamente
```
bundle exec rspec spec/controllers --format documentation --color 2>&1 | tee tmp/rspec/controllers.log || true
bundle exec rspec spec/features --format documentation --color 2>&1 | tee tmp/rspec/features.log || true
bundle exec rspec spec/matchers --format documentation --color 2>&1 | tee tmp/rspec/matchers.log || true
bundle exec rspec spec/models --format documentation --color 2>&1 | tee tmp/rspec/models.log || true
bundle exec rspec spec/requests --format documentation --color 2>&1 | tee tmp/rspec/requests.log || true
```
### 🔍 O que esses comandos fazem?
```
Formatam a saída no modo documentation

Usam --color para facilitar a leitura

Capturam stdout + stderr com 2>&1

Salvam tudo em tmp/rspec/*.log via tee

Nunca quebram o script, graças ao || true
```
🏁 Ideal para
```
🏭 CI/CD

🧹 Organização dos testes por categoria

🗂 Análise posterior via arquivos de log

🐛 Investigar erros sem bloquear o pipeline
```

Teste: Date: nov 21, 2025
```
O.S.       : Zorin OS 18 Core
Processor  : Intel® Core™ i7-9750H × 12
Memory     : 8,0 GiB
```
