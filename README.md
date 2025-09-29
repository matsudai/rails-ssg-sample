# README

Static site generation using Ruby on Rails.

This project uses a Rails application as a content management system and provides a Rake task to generate a static website.
The generated site can be served without `rails server`.

## Getting started

1. Clone this application base.

    ```sh
    git clone https://github.com/matsudai/rails-ssg-sample.git
    cd rails-ssg-sample
    ```

1. Create your app.

    Example: Blog app using rich text editor (ActionText).

    ```sh
    # 1. Enable ActionText.
    rails action_text:install
    bundle

    # 2. Scaffold.
    rails g scaffold post title:string content:rich_text

    # 3. Seeds (or `rails server` -> http://localhost:3000/posts/new).
    echo 'Post.create!(title: "sample", content: "<div><strong>Hello</strong>, <em>World</em><del>!!</del></div>")' >> db/seeds.rb

    # 4. Migrate and seeds.
    rails db:prepare
    ```

1. Configure SSG paths.

    Write `app/jobs/ssg_job.rb` .

    ```diff
      paths_with_queries = [
    -   "/"
    -   # "/posts",
    -   # "/posts/1"
    +   "/",
    +   "/posts",
    +   "/posts/1"
      ]
    ```

1. Generate the static site.

    ```sh
    # Generate
    rails ssg:build

    # Test
    rails ssg:serve # => http://localhost:4000

    # Ship
    mv tmp/public path/to/your/server
    ```

## MEMO

1. New Rails, Task and job.

    ```sh
    rails new rails-ssg-sample --css tailwind --skip-test
    cd rails-ssg-sample

    rails g task ssg # => lib/tasks/ssg.rake
    rails g job ssg # => app/jobs/ssg_job.rb
    ```

1. Gemfile (for `rails ssg:serve`)

    ```diff
    + gem "webrick", require: false
    ```

    ```sh
    bundle
    ```
