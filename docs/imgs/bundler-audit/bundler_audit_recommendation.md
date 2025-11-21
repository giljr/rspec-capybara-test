# Bundler-audit

Commands:

```bash
gem 'bundler-audit', require: false
bundle install
bundle exec bundler-audit update
bundle exec bundler-audit check --update
```

Caso erro - Reset:

```bash
git reset --hard
git checkout master
git branch -D bundler_audit
git log
```

| Gem                  | Versão | Versão Atualizada | CVE                                                                                                                                          | Criticidade             | Título / Descrição                                                                                          | Versão Segura |
| -------------------- | ------ | ----------------- | -------------------------------------------------------------------------------------------------------------------------------------------- | ----------------------- | ----------------------------------------------------------------------------------------------------------- | ------------- |
| rack                 | 2.2.7  | 3.2.1             | CVE-2024-25126<br>CVE-2024-26141<br>CVE-2024-26146<br>CVE-2025-25184<br>CVE-2025-27111<br>CVE-2025-27610<br>CVE-2025-32441<br>CVE-2025-46727 | Medium / High / Unknown | Multiple vulnerabilities in Rack: DoS, Log Injection, Local File Inclusion, Session issues, QueryParser DoS | 3.2.1         |
| rexml                | 3.2.5  | 3.4.4             | CVE-2024-35176<br>CVE-2024-39908<br>CVE-2024-41123<br>CVE-2024-41946<br>CVE-2024-43398<br>CVE-2024-49761                                     | Medium / High           | Multiple DoS and ReDoS vulnerabilities in REXML                                                             | 3.4.4         |
| nokogiri             | 1.15.3 | 1.18.10           | —                                                                                                                                            | High / Unknown          | Nokogiri patches vendored libxml2/libxslt for multiple CVEs                                                 | 1.18.10       |
| activesupport        | 7.0.6  | 7.1.5.2           | CVE-2023-38037                                                                                                                               | Medium                  | Possible File Disclosure of Locally Encrypted Files                                                         | 7.1.5.2       |
| puma                 | 5.6.6  | 6.6.1             | CVE-2023-40175<br>CVE-2024-21647<br>CVE-2024-45614                                                                                           | Medium                  | Multiple HTTP Smuggling & Header Normalization Vulnerabilities                                              | 6.6.1         |
| actionpack           | 7.0.6  | 7.1.5.2           | CVE-2024-26143<br>CVE-2024-28103<br>CVE-2024-41128<br>CVE-2024-47887<br>CVE-2024-54133                                                       | Medium / Unknown        | Multiple vulnerabilities: XSS, missing security headers, ReDoS in query filtering & HTTP Token, CSP bypass  | 7.1.5.2       |
| actiontext           | 7.0.6  | 7.1.5.2           | CVE-2024-34341<br>CVE-2024-47888                                                                                                             | Medium / Unknown        | Arbitrary Code Execution in Trix Editor; ReDoS in plain_text_for_blockquote_node                            | 7.1.5.2       |
| activestorage        | 7.0.6  | 7.1.5.2           | CVE-2024-26144<br>CVE-2025-24293                                                                                                             | Medium / Unknown        | Sensitive session info leak; Unsafe transformation methods                                                  | 7.1.5.2       |
| net-imap             | 0.3.6  | 0.5.10            | CVE-2025-25186<br>CVE-2025-43857                                                                                                             | Medium / Unknown        | Possible DoS by memory exhaustion in net-imap                                                               | 0.5.10        |
| thor                 | 1.2.2  | 1.4.0             | CVE-2025-54314                                                                                                                               | Low                     | Thor can construct an unsafe shell command from library input                                               | 1.4.0         |
| actionmailer         | 7.0.6  | 7.1.5.2           | CVE-2024-47889                                                                                                                               | Unknown                 | Possible ReDoS vulnerability in block_format in Action Mailer                                               | 7.1.5.2       |
| activerecord         | 7.0.6  | 7.1.5.2           | CVE-2025-55193                                                                                                                               | Unknown                 | Active Record logging vulnerable to ANSI escape injection                                                   | 7.1.5.2       |
| rails-html-sanitizer | 1.6.0  | 1.6.2             | CVE-2024-53985<br>CVE-2024-53986<br>CVE-2024-53987<br>CVE-2024-53988<br>CVE-2024-53989                                                       | Unknown                 | Multiple XSS vulnerabilities with certain configurations                                                    | 1.6.2         |
