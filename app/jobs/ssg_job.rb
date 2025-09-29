class SsgJob < ApplicationJob
  queue_as :default

  def perform
    session = ActionDispatch::Integration::Session.new(Rails.application)
    session.host!("localhost")

    paths_with_queries = [
      "/"
      # "/posts",
      # "/posts/1"
    ]

    paths_with_queries.each do |path_with_queries|
      session.get(path_with_queries)
      resp = session.response

      5.times do
        break unless resp.redirect?
        session.follow_redirect!
        resp = session.response
      end

      unless resp.successful?
        raise "Failed to get \"#{path_with_queries}\" (#{resp.status})"
      end

      path = URI.parse(path_with_queries).path
      filename = Pathname("/").join(path).cleanpath.relative_path_from("/")
      disk_filepath = Rails.root.join("tmp/public", filename, "index.html")

      FileUtils.mkdir_p(disk_filepath.dirname)
      File.write(disk_filepath, resp.body)
    end
  end
end
