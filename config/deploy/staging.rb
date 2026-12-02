# frozen_string_literal: true

set :rails_env, "staging"
set :branch, ENV.fetch("BRANCH", "main")

# rails-host-init delivers the staging key from Secrets Manager; there is no master.key here.
set :linked_files, ["config/credentials/staging.key"]

# Hosts come from DEPLOY_HOSTS (central workflow) or are discovered by tag (laptop).
hgpacker_servers user: "deployer", host_suffix: ".us-east-1", default_roles: %w[app web db]

# Postgres runs on the box (the AMI only has the client); nothing else creates the role or database.
set :required_packages, %w[postgresql]
before "deploy:migrate", "deploy:create_database"
