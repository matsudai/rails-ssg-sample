namespace :ssg do
  desc "Build the static site"
  task build: [ :environment, :clean, :"assets:precompile" ] do
    FileUtils.cp_r("public", "tmp/public")
    SsgJob.perform_now
  end

  desc "Clean the static site output directory"
  task clean: [ :environment, :"assets:clobber" ] do
    FileUtils.rm_rf("tmp/public")
  end

  desc "Serve the static site locally"
  task serve: :environment do
    require "un"
    old_args = ARGV.dup
    begin
      ARGV.replace(%w[tmp/public -p 4000])
      httpd
    ensure
      ARGV.replace(old_args)
    end
  end
end
